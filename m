From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Fri, 12 May 2023 17:27:45 +0000
Message-ID: <210452.c1546062900@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546062900
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up! We are planning to mark `openssl_1_1` as EOL before the 23.05 branch-off. This affects the following packages. Feel free to ping this issue for an expedited review/merge process.

- apeClex @yrashk
- ape @yrashk
- appflowy @DarkOnion0
- arcanist @thoughtpolice
- archiveopteryx @phunehehe
- avalonia-ilspy @AngryAnt
	- https://github.com/NixOS/nixpkgs/pull/231623
- aws-workspaces @mausch, @dylanmtaylor
- azure-static-sites-client @veehaitch
- break-time @cdepillabout
	- #231577 
- cargo-dephell @figsoda
	- #231514
- cfdyndns @colemickens
	- https://github.com/NixOS/nixpkgs/pull/231535
- chit @lilyball
	- #231562
- cinny-desktop @aveltras
	- https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546531798
- cqrlog @SCOTT-HAMILTON
- dogdns @bbigras, @figsoda 
	- #231508
- erlang_23 @ankhers, @Br1ght0ne, @DianaOlympos, @gleber, @happysalada, @minijackson, @yurrriq
  - wontfix; https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546099928
- espanso @kimat
- freeradius @sheenobu, @WilliButz, @lheckemann
	- https://github.com/NixOS/nixpkgs/pull/231491
- git-backup @marsam
	- #231575
- github-desktop @dan4ik605743
- gitlab-ee @globin, @krav, @talyz, @yayayayaka, @yu-re-ka
- gitlab @globin, @krav, @talyz, @yayayayaka, @yu-re-ka
- git-series @edef1c, @vmandela
	- #231550
- gvm-libs @fabaff
- habitat @rushmorem
	- #231526
- hadoop_3_3. hadoop3, hadoop @illustris
    - https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546456540
- heroic @aidalgol
	- https://github.com/NixOS/nixpkgs/pull/229355
- home-assistant-component-tests.matter @fabaff, @globin, @mweinelt, @Mic92
	- wontfix
- hydra-cli @gilligan, @nlewo
	- #231524 
- ioquake3 @rvolosatovs, @edolstra, @abbradar
- kodiPackages.steam-launcher @aanderse, @cpages, @edwtjo, @minijackson, @peterhoeg, @sephalon
