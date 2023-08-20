From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Lemmy Caddy config static path handling
Date: Sun, 20 Aug 2023 12:19:42 +0000
Message-ID: <249612.c1685270407@nixpkgs.nixlore.dev>
In-Reply-To: <249612@nixpkgs.nixlore.dev>
References: <249612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249612#issuecomment-1685270407
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @n3oney this looks like its defined with an environment variable. Did you try to add an export for this env var in the build step ?

I haven't, because I'm not aware of how to do that in overrideAttrs.
