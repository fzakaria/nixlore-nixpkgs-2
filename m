From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timidity: add enableVorbis option
Date: Mon, 13 Feb 2023 11:43:56 +0000
Message-ID: <201828.c1427802763@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828#issuecomment-1427802763
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding section in the manual is https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests. Also, have a look into the directory `nixos/tests`, there are many examples one can learn from. You could even write a parametrized test that runs once with vorbis and once without.
