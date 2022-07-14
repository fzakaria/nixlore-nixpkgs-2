From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Thu, 14 Jul 2022 01:52:58 +0000
Message-ID: <180931.c1183866174@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1183866174
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I made this comment too quickly and just realized you called out Go packages as being worked on in #179622 . So maybe Trivy isn't relevant here in your PR? But I don't see Trivy being unmarked as broken in that PR either so I don't know where it belongs.

Based on what @SuperSandro2000 said in #180704, I believe the plan is to address those packages in a follow up PR to keep the Go 1.18 update PR from growing out of hand.
