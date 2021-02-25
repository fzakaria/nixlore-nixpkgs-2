From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Thu, 25 Feb 2021 08:28:11 +0000
Message-ID: <114065.c785715098@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-785715098
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Maybe it mixes up clang and ld. I have seen that flag multiple in combination with clang but not ld. Making the package broken on darwin would also be okay for me.

Hmm, let me check further :muscle: could go for a separate PR for `perlPackages.PerlIOLayers` in that case, to go ahead of this one.
