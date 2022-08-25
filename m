From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: 0.10.0 -> 0.11.0
Date: Thu, 25 Aug 2022 02:02:04 +0000
Message-ID: <187600.c1226682297@nixpkgs.nixlore.dev>
In-Reply-To: <187600@nixpkgs.nixlore.dev>
References: <187600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187600#issuecomment-1226682297
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The json file was introduced to separate data from nix code.
This makes the update script much simpler and less error prone.
I stole that pattern from yu-re-ka actually.
I quite like it, but I'm not married to it.
