From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linuxPackages=5Fhardkernel=5Flatest.usbip:_pull?= =?utf-8?q?_upstream_fix_for_-fno-com=E2=80=A6?=
Date: Sat, 04 Jun 2022 06:55:44 +0000
Message-ID: <176199.c1146552705@nixpkgs.nixlore.dev>
In-Reply-To: <176199@nixpkgs.nixlore.dev>
References: <176199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176199#issuecomment-1146552705
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch fails to apply to 4.14 kernel branches with more backports. Looks like it's only `hardkernel` that misses it.
