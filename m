From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] lxqt: 1.1.0 -> 1.2.0
Date: Thu, 10 Nov 2022 16:44:38 +0000
Message-ID: <200380.c1310582537@nixpkgs.nixlore.dev>
In-Reply-To: <200380@nixpkgs.nixlore.dev>
References: <200380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200380#issuecomment-1310582537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 200380` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

33 packages built:

- CuboCore.coreterminal
- lxqt.compton-conf
- lxqt.libfm-qt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.qtxdg-tools
- lxqt.screengrab
- lxqt.xdg-desktop-portal-lxqt
- virt-manager-qt

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

CuboCore.coreterminal:

warning: EvalError
Cannot evaluate attribute ‘CuboCore.coreterminal’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.compton-conf:

warning: EvalError
Cannot evaluate attribute ‘lxqt.compton-conf’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.libfm-qt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.libfm-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.liblxqt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.liblxqt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.libqtxdg:

warning: EvalError
Cannot evaluate attribute ‘lxqt.libqtxdg’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.libsysstat:

warning: EvalError
Cannot evaluate attribute ‘lxqt.libsysstat’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lximage-qt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lximage-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-about:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-about’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-admin:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-admin’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-archiver:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-archiver’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-build-tools:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-build-tools’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-config:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-config’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-globalkeys:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-globalkeys’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-notificationd:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-notificationd’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-openssh-askpass:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-openssh-askpass’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-panel:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-panel’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-policykit:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-policykit’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-powermanagement:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-powermanagement’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-qtplugin:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-qtplugin’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-runner:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-runner’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-session:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-session’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.lxqt-sudo:

warning: EvalError
Cannot evaluate attribute ‘lxqt.lxqt-sudo’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.obconf-qt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.obconf-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.pavucontrol-qt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.pavucontrol-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.qps:

warning: EvalError
Cannot evaluate attribute ‘lxqt.qps’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.qterminal:

warning: EvalError
Cannot evaluate attribute ‘lxqt.qterminal’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.qtermwidget:

warning: EvalError
Cannot evaluate attribute ‘lxqt.qtermwidget’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.qtxdg-tools:

warning: EvalError
Cannot evaluate attribute ‘lxqt.qtxdg-tools’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.screengrab:

warning: EvalError
Cannot evaluate attribute ‘lxqt.screengrab’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

lxqt.xdg-desktop-portal-lxqt:

warning: EvalError
Cannot evaluate attribute ‘lxqt.xdg-desktop-portal-lxqt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

pcmanfm-qt:

warning: EvalError
Cannot evaluate attribute ‘pcmanfm-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.

virt-manager-qt:

warning: EvalError
Cannot evaluate attribute ‘virt-manager-qt’ in ‘/nix/store/ikajhampfhxbs403gs9ca3ib7msgm12r-nixpkgs’.
