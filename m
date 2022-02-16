From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 05:07:17 +0000
Message-ID: <160102.c1041113327@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1041113327
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on x86_64-darwin
```
error: builder for '/nix/store/57hjcr4qp26j89ai47wdmd68mxjryrzd-xrootd-5.4.0.drv' failed to produce output path for output 'bin' at '/nix/store/yvhzc29qbrarxxx892fziz5nflnndi8p-xrootd-5.4.0-bin'
```
https://gist.github.com/veprbl/0334679fe712bc57465d8d51d4bd6224
