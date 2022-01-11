From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim setup broken on unstable
Date: Tue, 11 Jan 2022 09:22:31 +0000
Message-ID: <154299.c1009751412@nixpkgs.nixlore.dev>
In-Reply-To: <154299@nixpkgs.nixlore.dev>
References: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299#issuecomment-1009751412
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes my mistake in the documentation :'( 

Could you write a test of the setup that you used to build and now fails in  pkgs/applications/editors/neovim/tests.nix ? We can then fix it and having the test would help avoid regressions too.
