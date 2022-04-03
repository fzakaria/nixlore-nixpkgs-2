From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] maddy: 0.5.2 -> 0.5.4
Date: Sun, 03 Apr 2022 17:08:23 +0000
Message-ID: <166747.c1086909644@nixpkgs.nixlore.dev>
In-Reply-To: <166747@nixpkgs.nixlore.dev>
References: <166747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166747#issuecomment-1086909644
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 10.15 & nixos x86_64.

Are we confident that the package tests are actually testing anything? (fwiw backporting the nixos module to stable would probably be allowed as long as it doesn't affect any existing modules and it would mean we'd get the test with it...)
