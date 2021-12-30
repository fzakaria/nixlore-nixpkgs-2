From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 0.6 -> 0.7
Date: Thu, 30 Dec 2021 15:03:03 +0000
Message-ID: <152714.c1003066657@nixpkgs.nixlore.dev>
In-Reply-To: <152714@nixpkgs.nixlore.dev>
References: <152714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152714#issuecomment-1003066657
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I don't get this error locally when I run `nix-build -A openrgb`. Should I add mbedtls to nativeBuildInputs?

I am not familiar with mbedtls, are you sure if it needs to be in nativeBuildInputs and not something like buildInputs?
