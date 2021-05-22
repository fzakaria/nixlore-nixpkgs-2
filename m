From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sat, 22 May 2021 23:10:49 +0000
Message-ID: <124076.c846474500@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-846474500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier Can you confirm the font problem is fixed? In that case we should merge a PR with either just the `(hd0) → ($root)` commit or that *and* the revert backed out and resolve the blocker.
