From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix `extra-sandbox-paths` warning
Date: Sun, 08 Nov 2020 14:55:12 +0000
Message-ID: <103137.c723588174@nixpkgs.nixlore.dev>
In-Reply-To: <103137@nixpkgs.nixlore.dev>
References: <103137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103137#issuecomment-723588174
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nix/commit/ff4dea63c9403880500f82ce273713ecf793d2d9#commitcomment-43981658 I think config files should also support `extra-` just like the command line.
