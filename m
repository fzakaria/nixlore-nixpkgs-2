From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 04 Apr 2023 19:35:46 +0000
Message-ID: <224457.c1496494916@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1496494916
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our Ampere Altra boxes don't boot with the 6.1 LTS kernels. Was seen on the aarch64 community builder, but I expect this to also be an issue for our build farm.

https://github.com/nix-community/aarch64-build-box/pull/152

cc @cole-h @grahamc @vcunat  @Ma27 https://github.com/NixOS/nixpkgs/pull/215313
