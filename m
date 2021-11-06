From: "J4NV5" <J4NV5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 06 Nov 2021 05:47:08 +0000
Message-ID: <133984.c962399351@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-962399351
X-GitHub-Login: J4NV5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. After trying this update to nixpkgs i'm still getting a `ValueError: 'name' may not contain a dot '.' character.` from sourcehut.

@ddevault provide some help, he stated it was because flask was updated but sourcehut was not
