From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: Make daemon.conf structured
Date: Mon, 10 Oct 2022 18:57:33 +0000
Message-ID: <195341.c1273698194@nixpkgs.nixlore.dev>
In-Reply-To: <195341@nixpkgs.nixlore.dev>
References: <195341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195341#issuecomment-1273698194
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s what we are heading towards with [RFC 42](https://github.com/NixOS/rfcs/blob/fd559bdb8276901711e8813cbbf45a1f02578833/rfcs/0042-config-option.md). And it’s INI, or rather XDG/desktop/sytstemd keyfile type, not TOML.
