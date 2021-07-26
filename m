From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use named ref
Date: Mon, 26 Jul 2021 08:58:35 +0000
Message-ID: <130591.c886513137@nixpkgs.nixlore.dev>
In-Reply-To: <130591@nixpkgs.nixlore.dev>
References: <130591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130591#issuecomment-886513137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not using bash 5 ? Is it because it's just a matter of making the PR to upgrade, or is there another reason?

I'm not aware.  It seems quite probable that there's no reason against and noone's dared/bothered to look into switching the default so far. (introduced in PR #53628)
