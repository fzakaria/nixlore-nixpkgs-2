From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: track latest gcc
Date: Mon, 04 Apr 2022 02:51:26 +0000
Message-ID: <144467.c1087055118@nixpkgs.nixlore.dev>
In-Reply-To: <144467@nixpkgs.nixlore.dev>
References: <144467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144467#issuecomment-1087055118
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on `aarch64-darwin`: 

```
$ nix log /nix/store/dbc42snki3zcfv6dlvxg9mlh8wcn79fg-gccgo-11.2.0.drv
http://ix.io/3UeL
```
