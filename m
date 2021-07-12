From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_psi-plus:_backport_=E2=80=9Cadd_unclechu_to_mai?= =?utf-8?q?ntainers=E2=80=9D_to_release-21.05?=
Date: Mon, 12 Jul 2021 01:16:20 +0000
Message-ID: <129813.c877901623@nixpkgs.nixlore.dev>
In-Reply-To: <129813@nixpkgs.nixlore.dev>
References: <129813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129813#issuecomment-877901623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually do not backport those changes. All changes need to go through master anyway if they exist on both branches which they always should as a release branch does not have more features than master, it can only have less or a subset of something.
