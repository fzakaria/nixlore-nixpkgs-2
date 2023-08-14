From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn: Can't find dotnet runtime
Date: Mon, 14 Aug 2023 09:08:40 +0000
Message-ID: <249075.c1676963311@nixpkgs.nixlore.dev>
In-Reply-To: <249075@nixpkgs.nixlore.dev>
References: <249075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249075#issuecomment-1676963311
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is an issue with buildDotnetModule.
I was looking at nixos-23.05 when I am on nixos-unstable.
