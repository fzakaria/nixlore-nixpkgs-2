From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nvidia=5Fx11:_390.151_=E2=86=92_390.154,_470.12?= =?utf-8?q?9.06_=E2=86=92_470.141.03,_515.57_=E2=86=92_515.65.01?=
Date: Mon, 10 Oct 2022 12:17:37 +0000
Message-ID: <184980.c1273227272@nixpkgs.nixlore.dev>
In-Reply-To: <184980@nixpkgs.nixlore.dev>
References: <184980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1273227272
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `nixpkgs/nixos-22.05#linuxKernels.packages.linux_5_19.nvidia_x11_legacy470` is indeed broken. @thiagokokada triggered a backport on the previous PR so maybe he can have a look?
