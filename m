From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] Emacs refactor
Date: Tue, 30 May 2023 12:35:49 +0000
Message-ID: <234937.c1568358049@nixpkgs.nixlore.dev>
In-Reply-To: <234937@nixpkgs.nixlore.dev>
References: <234937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234937#issuecomment-1568358049
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only visible point of contention is the inclusion of a beta release of a software.

On the other hand, the jumbo refactor
1. Is a better code (modesty aside)
2. Fixes a subtle bug, according to @adisbladis comment on previous PR: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913
