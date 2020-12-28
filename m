From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfshell: 0.8.1 -> unstable-2020-04-11
Date: Mon, 28 Dec 2020 00:06:38 +0000
Message-ID: <92531.c751532108@nixpkgs.nixlore.dev>
In-Reply-To: <92531@nixpkgs.nixlore.dev>
References: <92531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92531#issuecomment-751532108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 92531` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mpfshell
```
Ran 0 tests in 0.000s
```
Please add ``doCheck = false;`` and a pythonImportsCheck.
