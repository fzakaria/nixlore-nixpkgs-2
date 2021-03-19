From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanize: 3.1.0 -> 3.2.0
Date: Fri, 19 Mar 2021 20:19:20 +0000
Message-ID: <116957.c803098766@nixpkgs.nixlore.dev>
In-Reply-To: <116957@nixpkgs.nixlore.dev>
References: <116957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116957#issuecomment-803098766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116957` at f73946aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.flower
- python39Packages.flower

  4 packages failed to build:

- python38Packages.cassandra-driver <https://gist.github.com/e62fd350a9dc87330df18377c892d2ab>
- python38Packages.gremlinpython <https://gist.github.com/9ed3cc4ad6911733e5551545536b2cb2>
- python39Packages.cassandra-driver <https://gist.github.com/05153a77f5e34e9043988b7e7b3954c6>
- python39Packages.gremlinpython <https://gist.github.com/43d3b6c638607fafbcf0769d844f73a1>

  30 packages built successfully:

- agda-pkg <https://gist.github.com/94af6b2d27dc34adf2753df79cd447f0>
- gnome-keysign <https://gist.github.com/3262dea87ebd40572699ec95cf2175fd>
- klaus <https://gist.github.com/513d9e23e94fbe69e9a0e15831b2b67a> (python38Packages.klaus)
- magic-wormhole <https://gist.github.com/a63b7cd0f50adc31327d199874fb3009> (python38Packages.magic-wormhole)
- pgcli <https://gist.github.com/2410529e1887ee01fb42222c97aa4288> (python38Packages.pgcli)
- python38Packages.flask-common <https://gist.github.com/d694b29189158d7c1f7ffe8f78213db1>
- python38Packages.humanize <https://gist.github.com/4865cf9cd2aac519b0efc035a0613025>
- python38Packages.maya <https://gist.github.com/213df07f9243dfca02e24aff7c4e0887>
- python38Packages.radish-bdd <https://gist.github.com/ad22585ab3835d3ecdb9064063870bea>
- python38Packages.secure <https://gist.github.com/7a7e794869eefa59088e8abdc5bbb90e>
- python39Packages.flask-common <https://gist.github.com/7587224ebdf16650e0e35a692ea3762c>
- python39Packages.humanize <https://gist.github.com/51b8fba31d56dd938161dafceda1b84f>
- python39Packages.klaus <https://gist.github.com/f36965a3661b8168d16a0ccb5359bc3c>
- python39Packages.magic-wormhole <https://gist.github.com/c5475b758f2e18badc459931d0e39f5e>
- python39Packages.maya <https://gist.github.com/9afc78e4a09fdccec42a027a87f40b17>
- python39Packages.pgcli <https://gist.github.com/64e2dce14aeb93af61480491c31c175d>
- python39Packages.radish-bdd <https://gist.github.com/d87b84ed67e25b6cd592bfcdad7f0f4c>
- python39Packages.secure <https://gist.github.com/0806afa2c00a14217631e037bdd3518e>
- sourcehut.buildsrht <https://gist.github.com/bae6f52dff62ea510c62bb5ae6e00f8c>
- sourcehut.dispatchsrht <https://gist.github.com/021369f7bd41afee6dcf914585fe555b>
- sourcehut.gitsrht <https://gist.github.com/bc64f4d3e042548f0cbd0818200aa5c8>
- sourcehut.hgsrht <https://gist.github.com/1c3f20af24f394f5ffcb22b876329ed6>
- sourcehut.hubsrht <https://gist.github.com/02de811ff53819077a56fa32c6a9ca55>
- sourcehut.listssrht <https://gist.github.com/a1a08293d7cf1459f7de4030da66bdff>
- sourcehut.mansrht <https://gist.github.com/1f61fae15ea6179307e8357f6a069d11>
- sourcehut.metasrht <https://gist.github.com/29b335839e661dd935c0b9b896705235>
- sourcehut.pastesrht <https://gist.github.com/d5c9c7d8f1f40e79c040f32be11ddbe8>
- sourcehut.todosrht <https://gist.github.com/a572abad833ad9b4dfda741b4d5fc8f5>
- terraform-compliance <https://gist.github.com/6a2c20ea83108b7b848b59a3fb35193a>
- todoman <https://gist.github.com/fb80e7f31517885ced6c6a4cc5782615>

--------

Result of `nixpkgs-review pr 116957` at f73946aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.flower
- python39Packages.flower

  4 packages failed to build:

- python38Packages.cassandra-driver <https://gist.github.com/d76523f2725d4282a714011c092371d8>
- python38Packages.gremlinpython <https://gist.github.com/fa27753f63dba142d8836a3c3d0aa14f>
- python39Packages.cassandra-driver <https://gist.github.com/7f7cbfab519b503c02cf3d14704c39e3>
- python39Packages.gremlinpython <https://gist.github.com/9416ccb388a6190942bcddf4bd069a00>

  30 packages built successfully:

- agda-pkg <https://gist.github.com/26559f8533867ef37c77281a899deb3d>
- gnome-keysign <https://gist.github.com/21eeec6ae65ecbdd88b8813572a2e1b1>
- klaus <https://gist.github.com/fea9c574154b05c8d12f6994d7cf7edf> (python38Packages.klaus)
- magic-wormhole <https://gist.github.com/442840bae57484e0ed09ae77e4661842> (python38Packages.magic-wormhole)
- pgcli <https://gist.github.com/3875e5654644b18852b8b81b8f037c16> (python38Packages.pgcli)
- python38Packages.flask-common <https://gist.github.com/e67371eb1b5f06975d6fd78911015de5>
- python38Packages.humanize <https://gist.github.com/a6383c24ba2be49b8b88b3c358f60e39>
- python38Packages.maya <https://gist.github.com/e0eb682cdc3f402c1d5dce0a72a3ae70>
- python38Packages.radish-bdd <https://gist.github.com/1e240d9100a7df113170f7f5023d5fe1>
- python38Packages.secure <https://gist.github.com/45f81547da5ada91e7739b32d50f9af8>
- python39Packages.flask-common <https://gist.github.com/b25cbe5d53fbcacd7f944c7caf88a19d>
- python39Packages.humanize <https://gist.github.com/42f749c4538cbdd482a74d425be67287>
- python39Packages.klaus <https://gist.github.com/10c09580ba74b28d6111dea665b9c293>
- python39Packages.magic-wormhole <https://gist.github.com/135fde18eb7eaf4af9c615b9ac759b90>
- python39Packages.maya <https://gist.github.com/fa25bfd511e65e2718729340565bd20f>
- python39Packages.pgcli <https://gist.github.com/46c048e67a0c24e6ec22a5632b6a2e4c>
- python39Packages.radish-bdd <https://gist.github.com/aea6ebfa43f05806fc6f9e43e084da7b>
- python39Packages.secure <https://gist.github.com/5edadfc6be2e7195fa05d6ec839a84f5>
- sourcehut.buildsrht <https://gist.github.com/f941e003264d06058360b5639ce984c3>
- sourcehut.dispatchsrht <https://gist.github.com/5093661112585e15cd03c4c45e868ad5>
- sourcehut.gitsrht <https://gist.github.com/f51908f9fea64d4109fd783151086c5a>
- sourcehut.hgsrht <https://gist.github.com/bfe0fe98d9804ec3ee09e34eb03bd5f7>
- sourcehut.hubsrht <https://gist.github.com/38ce4456e999f7b83986b8d12aa2ee89>
- sourcehut.listssrht <https://gist.github.com/5b6256ad653ae94777dd699ed46c9864>
- sourcehut.mansrht <https://gist.github.com/64d25c12dfa897ef7c161817672763e0>
- sourcehut.metasrht <https://gist.github.com/86e26e362378ca99846342dee0d1e105>
- sourcehut.pastesrht <https://gist.github.com/0bf3293ea350e75db6b785f890be5986>
- sourcehut.todosrht <https://gist.github.com/a6e4b24183fc9ce65aa928c0c5179435>
- terraform-compliance <https://gist.github.com/31f47a7e4428d4c329f5a1a843026e80>
- todoman <https://gist.github.com/f676ac86fc7dede89d862ce6c27ec73c>
