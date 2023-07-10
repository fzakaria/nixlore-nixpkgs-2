From: "tbidne" <tbidne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Mon, 10 Jul 2023 04:12:39 +0000
Message-ID: <240235.c1628110737@nixpkgs.nixlore.dev>
In-Reply-To: <240235@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#issuecomment-1628110737
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah interesting @cdepillabout. I noticed the same thing as you actually (patch did not work, though I also am not sure why).

I'll proceed with the `rest-rewrite` hackage release, and circle back with another PR here if I can improve the nix situation / remove the need for that `mkdir` hack. I'll also take you up on the `maintainers` suggestion then.

Thanks again!
