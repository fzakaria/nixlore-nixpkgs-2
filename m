From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-papirus-folders: init at unstable-2023-02-03
Date: Thu, 23 Feb 2023 15:03:08 +0000
Message-ID: <214372.r1311501741@nixpkgs.nixlore.dev>
In-Reply-To: <214372@nixpkgs.nixlore.dev>
References: <214372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214372#pullrequestreview-1311501741
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me (as with previous PR before it got hecked) and it builds successfully with working icons directories

Also just as a quick note, this would shadow the `Papirus` theme if installed, but that seems to be intended behavior from upstream so it's fine (and it's not something I think you need to change)

Thanks for working on this!

---

Result of `nixpkgs-review pr 214372` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- catppuccin-papirus-folders

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
