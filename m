From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn: Can't find dotnet runtime
Date: Mon, 14 Aug 2023 09:31:13 +0000
Message-ID: <249075.c1676996694@nixpkgs.nixlore.dev>
In-Reply-To: <249075@nixpkgs.nixlore.dev>
References: <249075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249075#issuecomment-1676996694
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I am not the only one having this issue

I talked about this in the PR that introduced the bug (https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1664072919).

I have made a proof of concept for a fix: https://github.com/TomaSajt/nixpkgs/commit/ed60ed3562fd9497a0cbae6208ee6a94cf277b9e

I will open a PR for this, now that I know that I am not the only one experiencing this.
