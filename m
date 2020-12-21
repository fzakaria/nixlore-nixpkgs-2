From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 19:37:39 +0000
Message-ID: <107268.c749160031@nixpkgs.nixlore.dev>
In-Reply-To: <107268@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#issuecomment-749160031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107268` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.rdkit
- python38Packages.rdkit
- python39Packages.rdkit

  2 packages built:

- coordgenlibs
- maeparser

<1xyqxdqxwviq7b8jjxssxjlkldk01ms8dzqdjgvjs8n3fh7w0l11/details>
```
  100   391  100   391    0     0     73      0  0:00:05  0:00:05 --:--:-- 18619                                                                                                              100 2530k  100 2530k    0     0   378k      0  0:00:06  0:00:06 --:--:-- 4571k                                                                                                              unpacking source archive /private/tmp/nix-build-source.drv-0/AvalonToolkit_1.2.0.source.tar                                                                                                 error: zip file must contain a single file or directory.                                                                                                                                    hint: Pass stripRoot=false; to fetchzip to assume flat list of files
```
