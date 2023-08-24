From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 09:12:58 +0000
Message-ID: <251115.c1691311566@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691311566
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm more in favor of reverting https://github.com/NixOS/nixpkgs/pull/250551, since Hyprland does not support `wlr/workspaces` properly at the moment, and, as @NotAShelf said, `hyprland/workspaces` is not as complete as `wlr/workspaces`.~~
I'm in favor of this PR. Hyprland should fully support `wlr/workspaces` soon.

No offense, but the PR should've been tested by a few more people before being merged.
