From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix x11 tests
Date: Wed, 30 Sep 2020 16:09:33 +0000
Message-ID: <99136.c701490332@nixpkgs.nixlore.dev>
In-Reply-To: <99136@nixpkgs.nixlore.dev>
References: <99136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99136#issuecomment-701490332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's several other fonts which get installed. Since this is preventing people from doing a `nixos-rebuild` (without allowUnfree=true;, I'm going to merge. If a better alternative comes up, then I'll be happy to review that PR
