From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging the `Eclipse JDT Language Server` with nix, and placing it in nixpkgs:
Date: Wed, 23 Dec 2020 04:26:31 +0000
Message-ID: <97814.c749924157@nixpkgs.nixlore.dev>
In-Reply-To: <97814@nixpkgs.nixlore.dev>
References: <97814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97814#issuecomment-749924157
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matt-snider , Hello again, thanks for the response, substituting pkgs.CallPackage for import worked for me, and java-lsp is working in emacs with my (direnv+nix-direnv+emacs-direnv) setup, to work in isolated nix environments!
Anyways, thanks again for packaging java-lsp with nix!
