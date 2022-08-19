From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fortran: enable stackprotector on M1
Date: Fri, 19 Aug 2022 22:15:49 +0000
Message-ID: <187399.c1221130452@nixpkgs.nixlore.dev>
In-Reply-To: <187399@nixpkgs.nixlore.dev>
References: <187399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187399#issuecomment-1221130452
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-disaster. I built everything overnight and it's stuck:

```
[1/5107/5111 built (91 failed), 524 copied (2888.8/2890.7 MiB), 1827.1 MiB DL] building singular-4.3.1 (buildPhase): unset DISPLAY
```
