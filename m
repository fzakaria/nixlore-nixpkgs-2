From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Mon, 24 Jul 2023 22:48:19 +0000
Message-ID: <143732.c1648726182@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1648726182
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure. The RFC is about documentation. Indeed, its one-sentence description of itself is "Document the way to describe the level of support a platform can expect in Nixpkgs."

> The only place those lists need to appear as code is in Hydra's job lists (where they already do) and OfBorg's configuration files (where they already do).

> Putting it elsewhere is just gratuitous imposition of policy, not mechanism.

Do you suggest it is possible to consume the Hydra jobset list to auto-generate documentation for the purpose mentioned in the original post of that PR?

If so, that's fine, yes.
