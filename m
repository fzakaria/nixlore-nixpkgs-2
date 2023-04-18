From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BROKEN PACKAGE: Bottles doesn't start at all after the last update
Date: Tue, 18 Apr 2023 09:39:21 +0000
Message-ID: <226766.c1512764845@nixpkgs.nixlore.dev>
In-Reply-To: <226766@nixpkgs.nixlore.dev>
References: <226766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226766#issuecomment-1512764845
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream problem https://github.com/bottlesdevs/Bottles/issues/2788, it was fixed by https://github.com/bottlesdevs/Bottles/pull/2809.
I'll see if it's better to backport now or to wait for the next version.
(Someone already backported it on their own repo, https://github.com/ElXreno/nixpkgs/commit/36d1edc50e000761e71ec06d4688038901227a16)
