From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 18:17:12 +0000
Message-ID: <135934.c912723232@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-912723232
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimeys I did not intend this PR for the development workflow of `nix` users.

I am not a JS dev; And I am not a `prisma` developper.
I made it because I am trying to package a webapp as a `nixos/module`, and they use `prisma` to generate their DB from a schema.
(not that I don't care about `prisma` devs, but this use case is way beyond what I can test in a pertinent fashion :wink: )
