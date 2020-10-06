From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: use mountpoint as store
Date: Tue, 06 Oct 2020 11:52:53 +0000
Message-ID: <99493.c704216936@nixpkgs.nixlore.dev>
In-Reply-To: <99493@nixpkgs.nixlore.dev>
References: <99493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99493#issuecomment-704216936
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I do believe the error here `path '/nix/store/nvmqjsr9nh3vy7w2p6bqqmrjs17q5dfc-nix-3.0pre20200829_f156513' is not valid` is not related to `impure` flake. It should be a bug of nix itself.
