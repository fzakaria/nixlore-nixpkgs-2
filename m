From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Fri, 12 May 2023 17:28:07 +0000
Message-ID: <210452.c1546063251@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546063251
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- kore @JohnMH
- kotatogram-desktop @ilya-fedin
- kotatogram-desktop-with-webkit @ilya-fedin
- lutris @Madouura
- mariadb_104 @thoughtpolice, @ajs124, @dasJ
  - no support upstream, will fix if upstream provides it, otherwise use `mariadb_105` or newer
- mastodon @happy-river, @erictapen, @Izorkin, @ghuntley
- meli @0x4A6F, @matthiasbeyer
	- https://github.com/NixOS/nixpkgs/pull/231509
- minigalaxy @rapenne-s
- movine @netcrns 
	- #231565
- mrustc-bootstrap @progval, @r-burns
- mumble, murmur @infinisil, @felixsinger
  - https://github.com/NixOS/nixpkgs/pull/231522
- mysql80 @orivej
- n98-magerun @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- nzbget @pSub
	- #231755
- odp-dpdk @abuibrahim
	- https://github.com/NixOS/nixpkgs/pull/231530
- p4 @corngood, @impl
	- https://github.com/NixOS/nixpkgs/pull/231511
- pam_p11 @sbourdeauducq
  - https://github.com/NixOS/nixpkgs/pull/229917
- paperoni @marsam
	- #231584
- pcsc-safenet @wldhx
- percona-xtrabackup_8_0 @Izorkin
- percona-xtrabackup @Izorkin
- perl534Packages.NetZooKeeper @limeytexan, @ztzg
- perl536Packages.NetZooKeeper @limeytexan, @ztzg
- php80 @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Extensions.openssl @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Extensions.openssl-legacy @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.box @jtojnar, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.composer @offlinehacker, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.deployer @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.grumphp @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phan @apeschar
- php80Packages.phing @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phive @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phpcbf @CMCDragonkai, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.php-cs-fixer @jtojnar, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phpcs @javaguirre, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phpmd @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.php-parallel-lint @jtojnar, @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.phpstan @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.psalm @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php80Packages.psysh @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php81Extensions.openssl-legacy @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- php82Extensions.openssl-legacy @aanderse, @drupol, @etu, @globin, @Ma27, @talyz
- pig @svenkeidel
- playonlinux @pasqui23
- powershell @yrashk, @SRGOM, @p3psi-boo
- protontricks @kira-bruneau
- python310Packages.dask-yarn @illustris
- python310Packages.home-assistant-chip-core @fabaff, @globin, @mweinelt, @Mic92
	- wontfix 
- python310Packages.python-matter-server @fabaff, @globin, @mweinelt, @Mic92
	- wontfix 
- python310Packages.skein @alexbiehl, @illustris
- python311Packages.dask-yarn @illustris
- python311Packages.home-assistant-chip-core @fabaff, @globin, @mweinelt, @Mic92
	- wontfix 
- python311Packages.python-matter-server @fabaff, @globin, @mweinelt, @Mic92
	- wontfix
- python311Packages.skein @alexbiehl, @illustris
- python-matter-server @fabaff, @globin, @mweinelt, @Mic92
	- wontfix
