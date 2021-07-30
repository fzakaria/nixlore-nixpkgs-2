From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/package-list: use eval for password command
Date: Fri, 30 Jul 2021 21:32:17 +0000
Message-ID: <131971.c890164743@nixpkgs.nixlore.dev>
In-Reply-To: <131971@nixpkgs.nixlore.dev>
References: <131971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131971#issuecomment-890164743
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cabal: 'pass' exited with an error:
pass: invalid option -- 'n'
pass: invalid option -- '1'
```
Sorry, does not work with cabal, apparently.
