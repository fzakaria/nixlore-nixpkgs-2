From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Tue, 31 Jan 2023 10:27:21 +0000
Message-ID: <206907.c1410111403@nixpkgs.nixlore.dev>
In-Reply-To: <206907@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1410111403
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's intentionally based on recent master to avoid mixing up with (potential) regressions from `master..staging`.  This makes comparisons easier, e.g. now https://hydra.nixos.org/eval/1789845?compare=1789809
