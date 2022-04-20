From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aws-sdk-cpp:_1.9.150_=E2=86=92_1.9.238?=
Date: Wed, 20 Apr 2022 20:33:39 +0000
Message-ID: <169281.c1104431911@nixpkgs.nixlore.dev>
In-Reply-To: <169281@nixpkgs.nixlore.dev>
References: <169281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169281#issuecomment-1104431911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `pkgsi686Linux.aws-sdk-cpp` is still broken, and that's surprisingly [a channel blocker](https://hydra.nixos.org/build/174325169).  Well, maybe it's weird that this package even gets into the minimal ISO (or its build-time closure).
