From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Tue, 26 Sep 2023 07:54:16 +0000
Message-ID: <257229.c1735017965@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1735017965
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, okay the setup.sh prints an `@nix { ... }` line right before showPhaseHeader is called. So that is completely unaffected.
> 
> Otherwise nice PR, thanks!

Yes, I test this PR with nom as well. Thanks for the comment.
