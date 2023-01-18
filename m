From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 18 Jan 2023 18:34:16 +0000
Message-ID: <207211.r1254090585@nixpkgs.nixlore.dev>
In-Reply-To: <207211@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#pullrequestreview-1254090585
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks great to me now!

I tried to see if we could link from papirus-icon-theme (instead of copying from it) to save substituter space, but any scheme to do that would be much more complicated from what I can tell

So yeah let's stick with this implementation

---

Result of `nixpkgs-review pr 207211` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- catppuccin-papirus-folders

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
