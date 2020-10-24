From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission: use freeformType on settings and various fixes
Date: Sat, 24 Oct 2020 03:37:47 +0000
Message-ID: <96655.c715667060@nixpkgs.nixlore.dev>
In-Reply-To: <96655@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655#issuecomment-715667060
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to the things below, the descriptions of options `downloadDirPermissions` and `home` can be updated to reference the new options.

Done.

> Also as another improvement to this module: There's `homeDir` defined in a `let in` at the top which can be removed (its usages need to be fixed though).

Done.
