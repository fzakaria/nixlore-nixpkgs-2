From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Thu, 22 Dec 2022 22:23:49 +0000
Message-ID: <170466.c1363401878@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1363401878
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer before *somewhat rudely* force-pushing this on top of this PR, here's the equivalent changes:

 - https://github.com/NixOS/nixpkgs/compare/master...samueldr:nixpkgs:wip/tokodon

~~One caveat, since it's in the depths of Qt packaging, it is currently exposed as `plasma5Packages.tokodon`. I'm now looking into the correct way to alias this.~~
