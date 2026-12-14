# -*- coding: utf-8 -*-
# SPDX-FileCopyrightText: 2026 Tim Edwards and Simon Dorrer
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
# Description: Combined NFET/PFET L-sweep comparison for fet_size (Cgs and ro vs
# L, one trace per W, both device types on one sheet) plus the best ro-match
# point across the shared W grid.
# ============================================

import os
import numpy as np
import matplotlib.pyplot as plt
import ngspice2python as ng
from pathlib import Path
# ============================================

plt.close("all")

plt.rcParams.update({
    "text.usetex": False,
    "mathtext.fontset": "cm",
    "font.family": "serif",
    "font.size": 12,
})
# =========================================================================

def load(ngspice_file):
    l_v = ng.loadngspicecol(str(ngspice_file), "l_v")
    w_v = ng.loadngspicecol(str(ngspice_file), "w_v")
    gds_v = ng.loadngspicecol(str(ngspice_file), "gds_v")
    cgs_v = ng.loadngspicecol(str(ngspice_file), "cgs_v")
    id_v = ng.loadngspicecol(str(ngspice_file), "id_v")
    return l_v, w_v, 1.0 / gds_v, np.abs(cgs_v), id_v

def plot_traces(ax, l_v, w_v, y_v, w_unique, colors, ylabel, title, logy=False):
    for color, w_target in zip(colors, w_unique):
        mask = np.isclose(w_v, w_target)
        ax.plot(l_v[mask] * 1e6, y_v[mask], color=color, marker='o',
                 markersize=3, linewidth=1.3, label=f"{w_target*1e6:.2f}")
    ax.set_xlabel(r'$L$ ($\mu$m)')
    ax.set_ylabel(ylabel)
    ax.set_title(title)
    if logy:
        ax.set_yscale('log')
    ax.grid(visible=True, which='both', linestyle='--', alpha=0.4)

def find_best_ro_match(Ln, Wn, ROn, Lp, Wp, ROp):
    w_shared = np.intersect1d(np.round(Wn, 9), np.round(Wp, 9))
    best = None
    for w in w_shared:
        idx_n = np.where(np.isclose(Wn, w))[0]
        idx_p = np.where(np.isclose(Wp, w))[0]
        for i in idx_n:
            for j in idx_p:
                cost = abs(np.log10(ROn[i] / ROp[j]))
                if best is None or cost < best[0]:
                    best = (cost, w, Ln[i], Lp[j], ROn[i], ROp[j])
    return best

def find_best_ro_match_global(Ln, Wn, ROn, Lp, Wp, ROp):
    cost = np.abs(np.log10(ROn[:, None] / ROp[None, :]))
    i, j = np.unravel_index(np.argmin(cost), cost.shape)
    return (cost[i, j], Ln[i], Wn[i], Lp[j], Wp[j], ROn[i], ROp[j])

def find_best_joint_match_global(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp):
    id_cost = np.abs(np.log10(IDn[:, None] / IDp[None, :]))
    ro_cost = np.abs(np.log10(ROn[:, None] / ROp[None, :]))
    cost = np.maximum(id_cost, ro_cost)
    i, j = np.unravel_index(np.argmin(cost), cost.shape)
    return (cost[i, j], id_cost[i, j], ro_cost[i, j], Ln[i], Wn[i], Lp[j], Wp[j],
            IDn[i], IDp[j], ROn[i], ROp[j])

def find_best_joint_match_fixedW(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp):
    w_shared = np.intersect1d(np.round(Wn, 9), np.round(Wp, 9))
    best = None
    for w in w_shared:
        idx_n = np.where(np.isclose(Wn, w))[0]
        idx_p = np.where(np.isclose(Wp, w))[0]
        for i in idx_n:
            for j in idx_p:
                id_cost = abs(np.log10(IDn[i] / IDp[j]))
                ro_cost = abs(np.log10(ROn[i] / ROp[j]))
                cost = max(id_cost, ro_cost)
                if best is None or cost < best[0]:
                    best = (cost, id_cost, ro_cost, w, Ln[i], Lp[j], IDn[i], IDp[j], ROn[i], ROp[j])
    return best

def find_best_joint_match_fixedL(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp):
    l_shared = np.intersect1d(np.round(Ln, 9), np.round(Lp, 9))
    best = None
    for l in l_shared:
        idx_n = np.where(np.isclose(Ln, l))[0]
        idx_p = np.where(np.isclose(Lp, l))[0]
        for i in idx_n:
            for j in idx_p:
                id_cost = abs(np.log10(IDn[i] / IDp[j]))
                ro_cost = abs(np.log10(ROn[i] / ROp[j]))
                cost = max(id_cost, ro_cost)
                if best is None or cost < best[0]:
                    best = (cost, id_cost, ro_cost, l, Wn[i], Wp[j], IDn[i], IDp[j], ROn[i], ROp[j])
    return best

def find_best_ro_match_fixedL(Ln, Wn, ROn, Lp, Wp, ROp):
    l_shared = np.intersect1d(np.round(Ln, 9), np.round(Lp, 9))
    best = None
    for l in l_shared:
        idx_n = np.where(np.isclose(Ln, l))[0]
        idx_p = np.where(np.isclose(Lp, l))[0]
        for i in idx_n:
            for j in idx_p:
                cost = abs(np.log10(ROn[i] / ROp[j]))
                if best is None or cost < best[0]:
                    best = (cost, l, Wn[i], Wp[j], ROn[i], ROp[j])
    return best

def main():
    script_dir = Path(__file__).resolve().parent
    data_dir = script_dir / "data"
    figures_dir = script_dir / "figures"
    figures_dir.mkdir(parents=True, exist_ok=True)

    Ln, Wn, ROn, CGSn, IDn = load(data_dir / "fet_size_tb_nfet_lsweep.txt")
    Lp, Wp, ROp, CGSp, IDp = load(data_dir / "fet_size_tb_pfet_lsweep.txt")

    w_unique_n = np.unique(np.round(Wn, 9))
    w_unique_p = np.unique(np.round(Wp, 9))
    colors_n = plt.cm.viridis(np.linspace(0, 1, len(w_unique_n)))
    colors_p = plt.cm.viridis(np.linspace(0, 1, len(w_unique_p)))

    fig, axs = plt.subplots(2, 2, figsize=(14, 10))

    plot_traces(axs[0, 0], Ln, Wn, CGSn, w_unique_n, colors_n,
                r'$C_\mathrm{gs}$ (F)', 'NFET (3.3V) - $C_\\mathrm{gs}$ vs $L$')
    plot_traces(axs[0, 1], Lp, Wp, CGSp, w_unique_p, colors_p,
                r'$C_\mathrm{gs}$ (F)', 'PFET (3.3V) - $C_\\mathrm{gs}$ vs $L$')
    plot_traces(axs[1, 0], Ln, Wn, ROn, w_unique_n, colors_n,
                r'$r_o$ ($\Omega$)', 'NFET (3.3V) - $r_o$ vs $L$', logy=True)
    plot_traces(axs[1, 1], Lp, Wp, ROp, w_unique_p, colors_p,
                r'$r_o$ ($\Omega$)', 'PFET (3.3V) - $r_o$ vs $L$', logy=True)

    for ax in axs[0]:
        ax.legend(title=r'$W$ ($\mu$m)', fontsize=7, ncol=2)

    best_w = find_best_ro_match(Ln, Wn, ROn, Lp, Wp, ROp)
    cost_w, w_best, ln_best, lp_best, ron_best, rop_best = best_w

    best_l = find_best_ro_match_fixedL(Ln, Wn, ROn, Lp, Wp, ROp)
    cost_l, l_best, wn_best, wp_best, ron_best_l, rop_best_l = best_l

    best_g = find_best_ro_match_global(Ln, Wn, ROn, Lp, Wp, ROp)
    cost_g, ln_best_g, wn_best_g, lp_best_g, wp_best_g, ron_best_g, rop_best_g = best_g

    best_j = find_best_joint_match_global(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp)
    (cost_j, idcost_j, rocost_j, ln_best_j, wn_best_j, lp_best_j, wp_best_j,
     idn_best_j, idp_best_j, ron_best_j, rop_best_j) = best_j

    best_jw = find_best_joint_match_fixedW(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp)
    (cost_jw, idcost_jw, rocost_jw, w_best_jw, ln_best_jw, lp_best_jw,
     idn_best_jw, idp_best_jw, ron_best_jw, rop_best_jw) = best_jw

    best_jl = find_best_joint_match_fixedL(Ln, Wn, IDn, ROn, Lp, Wp, IDp, ROp)
    (cost_jl, idcost_jl, rocost_jl, l_best_jl, wn_best_jl, wp_best_jl,
     idn_best_jl, idp_best_jl, ron_best_jl, rop_best_jl) = best_jl

    mark_kw_w = dict(marker='*', color='red', markersize=16, zorder=5,
                      markeredgecolor='black', markeredgewidth=0.6)
    mark_kw_l = dict(marker='*', color='cyan', markersize=16, zorder=5,
                      markeredgecolor='black', markeredgewidth=0.6)
    mark_kw_g = dict(marker='*', color='magenta', markersize=16, zorder=5,
                      markeredgecolor='black', markeredgewidth=0.6)
    mark_kw_j = dict(marker='*', color='lime', markersize=16, zorder=5,
                      markeredgecolor='black', markeredgewidth=0.6)
    mark_kw_jw = dict(marker='D', color='orange', markersize=10, zorder=5,
                       markeredgecolor='black', markeredgewidth=0.6)
    mark_kw_jl = dict(marker='D', color='yellow', markersize=10, zorder=5,
                       markeredgecolor='black', markeredgewidth=0.6)
    axs[1, 0].plot([ln_best * 1e6], [ron_best], **mark_kw_w)
    axs[1, 1].plot([lp_best * 1e6], [rop_best], **mark_kw_w)
    axs[1, 0].plot([l_best * 1e6], [ron_best_l], **mark_kw_l)
    axs[1, 1].plot([l_best * 1e6], [rop_best_l], **mark_kw_l)
    axs[1, 0].plot([ln_best_g * 1e6], [ron_best_g], **mark_kw_g)
    axs[1, 1].plot([lp_best_g * 1e6], [rop_best_g], **mark_kw_g)
    axs[1, 0].plot([ln_best_j * 1e6], [ron_best_j], **mark_kw_j)
    axs[1, 1].plot([lp_best_j * 1e6], [rop_best_j], **mark_kw_j)
    axs[1, 0].plot([ln_best_jw * 1e6], [ron_best_jw], **mark_kw_jw)
    axs[1, 1].plot([lp_best_jw * 1e6], [rop_best_jw], **mark_kw_jw)
    axs[1, 0].plot([l_best_jl * 1e6], [ron_best_jl], **mark_kw_jl)
    axs[1, 1].plot([l_best_jl * 1e6], [rop_best_jl], **mark_kw_jl)

    annotation_w = (
        f"Best ro match, FIXED W: W={w_best*1e6:.2f}um\n"
        f"NFET L={ln_best*1e6:.2f}um -> ro={ron_best/1e6:.2f}Mohm\n"
        f"PFET L={lp_best*1e6:.2f}um -> ro={rop_best/1e6:.2f}Mohm\n"
        f"mismatch: {10**cost_w:.2f}x"
    )
    annotation_l = (
        f"Best ro match, FIXED L: L={l_best*1e6:.2f}um\n"
        f"NFET W={wn_best*1e6:.2f}um -> ro={ron_best_l/1e6:.2f}Mohm\n"
        f"PFET W={wp_best*1e6:.2f}um -> ro={rop_best_l/1e6:.2f}Mohm\n"
        f"mismatch: {10**cost_l:.2f}x"
    )
    annotation_g = (
        f"Best ro match, GLOBAL (no shared W or L): \n"
        f"NFET W={wn_best_g*1e6:.2f}um L={ln_best_g*1e6:.2f}um -> ro={ron_best_g/1e6:.2f}Mohm\n"
        f"PFET W={wp_best_g*1e6:.2f}um L={lp_best_g*1e6:.2f}um -> ro={rop_best_g/1e6:.2f}Mohm\n"
        f"mismatch: {10**cost_g:.2f}x"
    )
    annotation_j = (
        f"Best Id+ro JOINT match, GLOBAL (no shared W or L):\n"
        f"NFET W={wn_best_j*1e6:.2f}um L={ln_best_j*1e6:.2f}um -> Id={idn_best_j*1e6:.3f}uA ro={ron_best_j/1e6:.2f}Mohm\n"
        f"PFET W={wp_best_j*1e6:.2f}um L={lp_best_j*1e6:.2f}um -> Id={idp_best_j*1e6:.3f}uA ro={rop_best_j/1e6:.2f}Mohm\n"
        f"Id mismatch: {10**idcost_j:.2f}x   ro mismatch: {10**rocost_j:.2f}x"
    )
    annotation_jw = (
        f"Best Id+ro JOINT match, FIXED W: W={w_best_jw*1e6:.2f}um\n"
        f"NFET L={ln_best_jw*1e6:.2f}um -> Id={idn_best_jw*1e6:.3f}uA ro={ron_best_jw/1e6:.2f}Mohm\n"
        f"PFET L={lp_best_jw*1e6:.2f}um -> Id={idp_best_jw*1e6:.3f}uA ro={rop_best_jw/1e6:.2f}Mohm\n"
        f"Id mismatch: {10**idcost_jw:.2f}x   ro mismatch: {10**rocost_jw:.2f}x"
    )
    annotation_jl = (
        f"Best Id+ro JOINT match, FIXED L: L={l_best_jl*1e6:.2f}um\n"
        f"NFET W={wn_best_jl*1e6:.2f}um -> Id={idn_best_jl*1e6:.3f}uA ro={ron_best_jl/1e6:.2f}Mohm\n"
        f"PFET W={wp_best_jl*1e6:.2f}um -> Id={idp_best_jl*1e6:.3f}uA ro={rop_best_jl/1e6:.2f}Mohm\n"
        f"Id mismatch: {10**idcost_jl:.2f}x   ro mismatch: {10**rocost_jl:.2f}x"
    )
    fig.suptitle(annotation_w + "\n\n" + annotation_l + "\n\n" + annotation_g + "\n\n" + annotation_j
                 + "\n\n" + annotation_jw + "\n\n" + annotation_jl,
                 fontsize=7, y=1.00)
    print(annotation_w)
    print()
    print(annotation_l)
    print()
    print(annotation_g)
    print()
    print(annotation_j)
    print()
    print(annotation_jw)
    print()
    print(annotation_jl)

    plt.tight_layout()

    fig.savefig(str(figures_dir / "fet_size_tb_nfet_pfet_compare.svg"), bbox_inches='tight')
    fig.savefig(str(figures_dir / "fet_size_tb_nfet_pfet_compare.pdf"), bbox_inches='tight')
    fig.savefig(str(figures_dir / "fet_size_tb_nfet_pfet_compare.png"), bbox_inches='tight', dpi=130)

    if os.environ.get("SHOW_PLOTS"):
        plt.show()
    # =========================================================================

if __name__ == '__main__':
    main()
# =========================================================================
