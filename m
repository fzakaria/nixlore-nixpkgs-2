From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/generic-extlinux-compatible:_implement_ap?= =?utf-8?q?pend_secrets_to_initrd=E2=80=A6?=
Date: Mon, 25 Sep 2023 11:04:34 +0000
Message-ID: <240358.c1733444458@nixpkgs.nixlore.dev>
In-Reply-To: <240358@nixpkgs.nixlore.dev>
References: <240358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240358#issuecomment-1733444458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed by bisection that 94e939985b7730fd74b1c2e03292661734b490f0 is the culprit.
