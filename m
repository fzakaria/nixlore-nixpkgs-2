From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Mon, 22 Apr 2024 16:36:48 +0000
Message-ID: <214021.c2070159919@nixpkgs.nixlore.dev>
In-Reply-To: <214021@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#issuecomment-2070159919
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now updated this PR to use the implementation from https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1400717262, removed the note on stack overflows and updated the docs to fix the new conventions.

This is long overdue and has gotten enough feedback already, so I'll merge this myself fairly soon. We can make further improvements in future PRs :)
