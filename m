From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add extraConfig option
Date: Tue, 20 Dec 2022 23:11:56 +0000
Message-ID: <207049.c1360437476@nixpkgs.nixlore.dev>
In-Reply-To: <207049@nixpkgs.nixlore.dev>
References: <207049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207049#issuecomment-1360437476
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand it config that comes after the include statement is only considered if the include statement is true?

That's true only for [conditional includes](https://git-scm.com/docs/git-config#_conditional_includes).
