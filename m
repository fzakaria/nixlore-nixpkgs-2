From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quarto for darwin
Date: Tue, 19 Sep 2023 08:35:17 +0000
Message-ID: <251957.c1725063775@nixpkgs.nixlore.dev>
In-Reply-To: <251957@nixpkgs.nixlore.dev>
References: <251957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1725063775
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sagikazarmark that’s great! Since there’s no difference between the packages, could you open the PR to get this latest version of quarto on nixpkgs? Also by adding this line     

https://github.com/b-rodrigues/nixpkgs/blob/1a5bf733d96e5ea458aee52dc487b7350115d5aa/pkgs/development/libraries/quarto/default.nix#L87

 so that it builds on all platforms (and also adding "aarch64")

I can do it too if you prefer

Cheers
