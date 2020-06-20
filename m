From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge nixos-hardware into nixpkgs under `/nixos/hardware`"
Date: Sat, 20 Jun 2020 12:26:01 +0000
Message-ID: <91165.c646988192@nixpkgs.nixlore.dev>
In-Reply-To: <91165@nixpkgs.nixlore.dev>
References: <91165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91165#issuecomment-646988192
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WRT license compatibility, nixos-hardware is CC0-1.0, which is public domain dedication with a fallback public license with no license redistribution condition. It can be safely removed in favor of top-level MIT. https://creativecommons.org/publicdomain/zero/1.0/

Agree it should be discussed more.
