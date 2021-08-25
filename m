From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: drop writeC
Date: Wed, 25 Aug 2021 16:23:57 +0000
Message-ID: <135642.c905685353@nixpkgs.nixlore.dev>
In-Reply-To: <135642@nixpkgs.nixlore.dev>
References: <135642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135642#issuecomment-905685353
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted that there is a different `writeCBin` at the top-level. I suppose it's still good to go?

https://github.com/NixOS/nixpkgs/blob/3f3e055bcde0a09d039111392fc9d75fec7c3ace/pkgs/build-support/trivial-builders.nix#L252
