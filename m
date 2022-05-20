From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Fri, 20 May 2022 04:01:33 +0000
Message-ID: <173702.c1132433304@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1132433304
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of #171177.

Fixes the test breakages unearthed by the subdirectory fix.

@NixOS/nixos-release-managers: Should build fixes be split into to per-package commits or should they stay as part of this a single commit?
