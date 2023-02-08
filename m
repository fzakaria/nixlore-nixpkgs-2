From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.mkDerivation: use lib.{fix,extends} instead of //
Date: Wed, 08 Feb 2023 15:08:20 +0000
Message-ID: <171543.c1422744563@nixpkgs.nixlore.dev>
In-Reply-To: <171543@nixpkgs.nixlore.dev>
References: <171543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171543#issuecomment-1422744563
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should use lib.fix and lib.extends instead of .overrideAttrs as those have less performance impact

Can you tell me a bit more about `it` ? What files are you talking about?

Also, do you plan to update your PR ?
