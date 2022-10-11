From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: Make daemon.conf structured
Date: Tue, 11 Oct 2022 10:37:46 +0000
Message-ID: <195341.c1274482783@nixpkgs.nixlore.dev>
In-Reply-To: <195341@nixpkgs.nixlore.dev>
References: <195341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195341#issuecomment-1274482783
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That’s what we are heading towards with [RFC 42](https://github.com/NixOS/rfcs/blob/fd559bdb8276901711e8813cbbf45a1f02578833/rfcs/0042-config-option.md). And it’s INI, or rather XDG/desktop/sytstemd keyfile type, not TOML.

I found some references to toml library in fwupd, thought it is) Strings without quoting should've been a dead giveaway)
