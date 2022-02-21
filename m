From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chia: 1.2.11 -> 1.3.0
Date: Mon, 21 Feb 2022 19:47:12 +0000
Message-ID: <159278.c1047182858@nixpkgs.nixlore.dev>
In-Reply-To: <159278@nixpkgs.nixlore.dev>
References: <159278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159278#issuecomment-1047182858
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by maturin 0.12.9

https://github.com/Chia-Network/clvm_rs/blob/main/wheel/pyproject.toml requires 0.11, for some reason 0.1.15 worked
