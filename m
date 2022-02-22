From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] meson: add Rust cross support
Date: Tue, 22 Feb 2022 11:41:38 +0000
Message-ID: <159064.c1047710632@nixpkgs.nixlore.dev>
In-Reply-To: <159064@nixpkgs.nixlore.dev>
References: <159064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159064#issuecomment-1047710632
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I changed it was that the `rust` functions were inaccessible in make-derivation.nix.  Are you saying there's a way to use them there?
