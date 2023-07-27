From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Thu, 27 Jul 2023 16:48:10 +0000
Message-ID: <245440.c1653986563@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#issuecomment-1653986563
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f68995642f6efc4fb0d4b208a5e90864237407ba broke pylint and by extension all nixos tests.
