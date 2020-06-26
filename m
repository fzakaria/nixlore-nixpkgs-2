From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtomcrypt: fix CVE-2019-17362 (security)
Date: Fri, 26 Jun 2020 13:26:47 +0000
Message-ID: <91520.c650178245@nixpkgs.nixlore.dev>
In-Reply-To: <91520@nixpkgs.nixlore.dev>
References: <91520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91520#issuecomment-650178245
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bitkeeper` was already broken before.

```
$ ./hydra-status-unstable.sh bitkeeper
Last status of bitkeeper = Failed
```
