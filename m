From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Mon, 08 Nov 2021 09:59:43 +0000
Message-ID: <144650.c962987995@nixpkgs.nixlore.dev>
In-Reply-To: <144650@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#issuecomment-962987995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we have quite a number of rebuilds.

That does not matter for the breaking change policy. It is about not bumping compilers like gcc to a breaking version.

> Let the @NixOS/nixos-release-managers decide where they prefer this PR. Feel free to re-target as required before merging.

jonringer is the release manager.
