# -*- coding: utf-8 -*-
# SPDX-FileCopyrightText: 2026 Tim Edwards and Simon Dorrer
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
# Description: PFET L-sweep plots (Cgs, ro vs L, one trace per W) for fet_size.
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
    "font.size": 14,
})
# =========================================================================

def main():
    script_dir = Path(__file__).resolve().parent
    data_dir = script_dir / "data"
    figures_dir = script_dir / "figures"
    figures_dir.mkdir(parents=True, exist_ok=True)

    ngspice_file = data_dir / "fet_size_tb_pfet_lsweep.txt"

    l_v = ng.loadngspicecol(str(ngspice_file), "l_v")
    w_v = ng.loadngspicecol(str(ngspice_file), "w_v")
    gds_v = ng.loadngspicecol(str(ngspice_file), "gds_v")
    cgs_v = ng.loadngspicecol(str(ngspice_file), "cgs_v")

    ro_v = 1.0 / gds_v
    cgs_abs = np.abs(cgs_v)

    w_unique = np.unique(np.round(w_v, 9))
    colors = ['#0c5da5', '#ff6b35', '#2f855a', '#7c3aed', '#c026d3', '#b45309', '#0891b2']

    fig1, ax1 = plt.subplots(figsize=(8, 6))
    fig2, ax2 = plt.subplots(figsize=(8, 6))

    for idx, w_target in enumerate(w_unique):
        mask = np.isclose(w_v, w_target)
        color = colors[idx % len(colors)]
        label = f"W = {w_target * 1e6:.2f} um"

        ax1.plot(l_v[mask] * 1e6, cgs_abs[mask], color=color, marker='o',
                 linewidth=2.0, label=label)
        ax2.plot(l_v[mask] * 1e6, ro_v[mask], color=color, marker='o',
                 linewidth=2.0, label=label)

    ax1.set_xlabel(r'$L$ ($\mu$m)')
    ax1.set_ylabel(r'$C_\mathrm{gs}$ (F)')
    ax1.set_title('PFET (3.3V) - $C_\\mathrm{gs}$ vs $L$')
    ax1.grid(visible=True, which='both', linestyle='--', alpha=0.5)
    ax1.legend()
    fig1.tight_layout()

    ax2.set_xlabel(r'$L$ ($\mu$m)')
    ax2.set_ylabel(r'$r_o$ ($\Omega$)')
    ax2.set_yscale('log')
    ax2.set_title('PFET (3.3V) - $r_o$ vs $L$')
    ax2.grid(visible=True, which='both', linestyle='--', alpha=0.5)
    ax2.legend()
    fig2.tight_layout()

    fig1.savefig(str(figures_dir / "fet_size_tb_pfet_lsweep_cgs.svg"), bbox_inches='tight')
    fig1.savefig(str(figures_dir / "fet_size_tb_pfet_lsweep_cgs.pdf"), bbox_inches='tight')
    fig2.savefig(str(figures_dir / "fet_size_tb_pfet_lsweep_ro.svg"), bbox_inches='tight')
    fig2.savefig(str(figures_dir / "fet_size_tb_pfet_lsweep_ro.pdf"), bbox_inches='tight')
    np.savetxt(str(figures_dir / "fet_size_tb_pfet_lsweep.csv"),
               np.column_stack((l_v, w_v, cgs_abs, ro_v)), comments="",
               header="l_v,w_v,cgs_abs,ro", delimiter=",")

    if os.environ.get("SHOW_PLOTS"):
        plt.show()
    # =========================================================================

if __name__ == '__main__':
    main()
# =========================================================================
