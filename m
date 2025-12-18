From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: 'i686-linux' with features {} is required [...] but I am a 'x86_64-linux'
Date: Thu, 18 Dec 2025 12:40:25 +0000
Message-ID: <109661.c3670094952@nixpkgs.nixlore.dev>
In-Reply-To: <109661@nixpkgs.nixlore.dev>
References: <109661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109661#issuecomment-3670094952
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an issue with your builder configuration, definitely not a regression.

But I did not change anything besides updating the flake.lock. What builder configuration should I look for? Could it have something to do with me using [nix-monitored](https://github.com/ners/nix-monitored)?

And how is this issue completed if we neither found the cause nor a solution?
