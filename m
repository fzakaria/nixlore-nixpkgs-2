From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Installation fails with "variable $src or $srcs should point to the source"
Date: Thu, 22 Apr 2021 16:31:53 +0000
Message-ID: <120226.c824996308@nixpkgs.nixlore.dev>
In-Reply-To: <120226@nixpkgs.nixlore.dev>
References: <120226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120226#issuecomment-824996308
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken with one of the recent channel updates:

```
working: "20.09.3882.5c0e6a8c319"
broken:   "20.09.3888.4263ba5e133"
```
