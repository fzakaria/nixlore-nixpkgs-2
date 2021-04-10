From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Sat, 10 Apr 2021 07:49:36 +0000
Message-ID: <113185.c817095760@nixpkgs.nixlore.dev>
In-Reply-To: <113185@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#issuecomment-817095760
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a hash mismatch in the module test build:

https://logs.nix.ci/?attempt_id=5104d8ba-e859-4b1c-bb74-3426ed151b4d&key=nixos%2Fnixpkgs.113185

I verified it myself as well with `nixpkgs-review` on my machine.
