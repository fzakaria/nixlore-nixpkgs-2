From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.1 -> 0.9.2
Date: Thu, 07 Sep 2023 12:29:20 +0000
Message-ID: <253839.c1710067086@nixpkgs.nixlore.dev>
In-Reply-To: <253839@nixpkgs.nixlore.dev>
References: <253839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253839#issuecomment-1710067086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` has succesfully built the 1632 affected packages (on `x86-64_linux`).
The resulting `env` fails to build due to [this unrelated bug](https://github.com/NixOS/nixpkgs/issues/253644).
