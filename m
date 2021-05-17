From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop upgrade to v 1.36.3 results in core dump when starting
Date: Mon, 17 May 2021 19:07:50 +0000
Message-ID: <123398.c842562258@nixpkgs.nixlore.dev>
In-Reply-To: <123398@nixpkgs.nixlore.dev>
References: <123398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123398#issuecomment-842562258
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOs 20.03.3021

Maybe you forgot to update your channel to NixOS 20.09? NixOS 20.03 was only supported for one month after the 20.09 release (~2020-10-01 or so). On both nixos-20.09 and nixos-unstable the Signal-Desktop version should be 5.1.0.
Feel free to reopen if version 5.1.0 still crashes.
