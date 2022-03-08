From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: allow quoted values in /etc/os-release
Date: Tue, 08 Mar 2022 13:40:15 +0000
Message-ID: <163320.c1061788242@nixpkgs.nixlore.dev>
In-Reply-To: <163320@nixpkgs.nixlore.dev>
References: <163320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163320#issuecomment-1061788242
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


It's not super urgent, as a NixOS installation would have /etc/NIXOS so this check would only be hit in that if missing.
