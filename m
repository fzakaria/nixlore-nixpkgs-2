From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-ast: 1.4.1 -> 1.4.3
Date: Sat, 12 Jun 2021 13:59:28 +0000
Message-ID: <126636.c860057365@nixpkgs.nixlore.dev>
In-Reply-To: <126636@nixpkgs.nixlore.dev>
References: <126636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126636#issuecomment-860057365
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add `pythonImportsCheck`.

Done.

I also added pytest, but pytestCheckHook doesn't work for this for... somewhat convoluted sys.path reasons.
