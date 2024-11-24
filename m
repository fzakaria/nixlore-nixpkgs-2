From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Sun, 24 Nov 2024 21:51:41 +0000
Message-ID: <260915.c2496252969@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-2496252969
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who is this for? If you want max. stability, pin Nixpkgs, or at least be explicit about the version. If you're after the latest release (with `nix-shell` for example), you'd expect the unsuffixed attribute to be that.
