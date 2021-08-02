From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/networking: replace name with pname&version
Date: Mon, 02 Aug 2021 08:14:44 +0000
Message-ID: <132341.c890820643@nixpkgs.nixlore.dev>
In-Reply-To: <132341@nixpkgs.nixlore.dev>
References: <132341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132341#issuecomment-890820643
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132341` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- aqemu
- hhvm
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb
- php74Packages.phpmd
- php80Packages.phpmd
- vtun

  2 packages blacklisted:

- tests.nixos-functions.nixosTest-test
- tests.trivial

  22 packages failed to build:

- cloud-init
- drush
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_12.virtualbox
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- prayer
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

  94 packages built:

- adminer
- alpine-make-vm-image
- php (apacheHttpdPackages.php ,php80)
- arcanist
- azureus
- bookstack
- cloud-utils
- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- coretoppings
- cot (python39Packages.cot)
- diffoscope
- easyeffects
- gnome.gnome-boxes
- networkmanager-vpnc (gnome.networkmanager-vpnc)
- icingaweb2
- libguestfs
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- lima
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- noip
- ntopng
- nylon
- out-of-tree
- pcapfix
- pdnsd
- pdsh
- phoronix-test-suite
- php74
- php74Extensions.imap
- php74Packages.box
- php74Packages.composer
- php74Packages.deployer
- php74Packages.php-cs-fixer
- php74Packages.php-parallel-lint
- php74Packages.phpcbf
- php74Packages.phpcs
- php74Packages.phpstan
- php74Packages.psalm
- php74Packages.psysh
- php80Extensions.imap
- php80Packages.box
- php80Packages.composer
- php80Packages.deployer
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- polygraph
- pulseeffects-legacy
- python38Packages.cot
- python38Packages.guestfs
- python39Packages.guestfs
- qcachegrind
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qtemu
- simh
- solo5
- srelay
- ssmtp
- surfraw
- swec
- toxvpn
- trickle
- ucspi-tcp
- udptunnel
- unit
- uwimap
- vagrant
- vde2
- vlan
- vpnc
- wakelan
- webalizer
- wp-cli
- x11_ssh_askpass
- xnbd
- yle-dl
