From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctranslate2: 3.18.0 -> 3.20.0; python310Packages.ctranslate2: unblock by using tensorflow-bin
Date: Sun, 24 Sep 2023 07:11:38 +0000
Message-ID: <257002.c1732506716@nixpkgs.nixlore.dev>
In-Reply-To: <257002@nixpkgs.nixlore.dev>
References: <257002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257002#issuecomment-1732506716
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jax (dependency of tensorflow-bin) is broken on nixos-unstable: https://hydra.nixos.org/build/236085123/nixlog/1
