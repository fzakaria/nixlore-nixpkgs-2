From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Sat, 14 May 2022 09:34:05 +0000
Message-ID: <172736.c1126680062@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1126680062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what of this PR would make it incompatible?

The interfaces would be different and not composable. I'm concerned about interface sprawl, but that might be a necessary evil.
