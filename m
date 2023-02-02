From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bintools: Add response file support to `ld-wrapper`
Date: Thu, 02 Feb 2023 21:21:52 +0000
Message-ID: <213831.c1414389574@nixpkgs.nixlore.dev>
In-Reply-To: <213831@nixpkgs.nixlore.dev>
References: <213831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213831#issuecomment-1414389574
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failed with:

```
The following tests FAILED:
        118 - bus_async_test_churn (SEGFAULT)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
error: builder for '/nix/store/mgcshrniwk02rqv9mzr6vzqq4d9g6zsb-aws-c-common-0.8.9.drv' failed with exit code 2;
```

Not sure if by related.
