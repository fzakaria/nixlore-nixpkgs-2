From: "SeniorMatt" <SeniorMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Fri, 26 Jun 2026 05:20:32 +0000
Message-ID: <126590.c4806595389@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-4806595389
X-GitHub-Login: SeniorMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could system.replaceDependencies.replacements work for the workaround, to avoid having to recompile pretty much the entirety of plasma?
> NVM: it build faster than I thought

I'm not really sure how exactly system.replaceDependencies.replacements works, but if it works any near the way it sounds, then I think this can be a good workaround.
