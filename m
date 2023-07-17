From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Mon, 17 Jul 2023 22:12:05 +0000
Message-ID: <244056.c1638956089@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1638956089
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We want contributions to be easy enough for any sufficiently motivated user to become a contributor.

Agreed, but I don't think we need the contributing section to be rendered in the manual for that. I think it would be better to just link to the source code README.md from the start of the Nixpkgs manual. This allows users to still discover it, but also have the source of truth be the main branch.

> We should not expect all users or contributors to navigate GitHub or even find the plain source files.

Users no, but contributors definitely need to know how to navigate GitHub and git, otherwise they can't contribute.

If we want to allow users without GitHub or git knowledge to contribute, we should have a brief section showing how to navigate GitHub and git, or better yet, link to tutorials explaining that.
