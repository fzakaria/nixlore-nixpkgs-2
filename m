From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: fix download URL
Date: Sun, 25 Apr 2021 19:27:05 +0000
Message-ID: <120614.c826376790@nixpkgs.nixlore.dev>
In-Reply-To: <120614@nixpkgs.nixlore.dev>
References: <120614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120614#issuecomment-826376790
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get lots of `AttributeError: 'cypari2.gen.Gen' object has no attribute 'bnf_get_fu'` when building locally, but I have no idea why. I'll run nixpkgs-review on https://github.com/NixOS/nixpkgs/pull/116365.
