From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fixup hash
Date: Sat, 02 Jul 2022 11:20:55 +0000
Message-ID: <179858.c1172881962@nixpkgs.nixlore.dev>
In-Reply-To: <179858@nixpkgs.nixlore.dev>
References: <179858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179858#issuecomment-1172881962
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like neovide is in cache and `nix-build -A neovide --check` works too on master: on which platforms is the build supposed to fail ?
