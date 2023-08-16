From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"docutils:_0.19_=E2=86=92_0.20.1"?=
Date: Wed, 16 Aug 2023 07:36:35 +0000
Message-ID: <249446.c1680112012@nixpkgs.nixlore.dev>
In-Reply-To: <249446@nixpkgs.nixlore.dev>
References: <249446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249446#issuecomment-1680112012
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might it make more sense to have a `docutils-0_19` version for legacy purposes if Sphinx is problem? There are a couple of OCaml packages like this I know. I’m still against reverting progress just because an outdated downstream dependency isn’t taken care of.

I’m currently already using features from the latest version.
