From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide fails to run
Date: Thu, 10 Jun 2021 13:22:35 +0000
Message-ID: <125818.c858618854@nixpkgs.nixlore.dev>
In-Reply-To: <125818@nixpkgs.nixlore.dev>
References: <125818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125818#issuecomment-858618854
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing as a non-nix bug. Neovide has some known quirks, these will hopefully be solved with the opengl release. For instance opengl starts for me but refuses to input `:` or `_` which is troublesome in a vim based editor.
