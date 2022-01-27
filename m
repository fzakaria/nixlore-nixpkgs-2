From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] postfix: 3.6.3 -> 3.6.4
Date: Thu, 27 Jan 2022 20:54:37 +0000
Message-ID: <157020.r865417607@nixpkgs.nixlore.dev>
In-Reply-To: <157020@nixpkgs.nixlore.dev>
References: <157020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157020#pullrequestreview-865417607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/157020

1 package failed to build:
python38Packages.mailman

4 packages built:
mailman postfix python39Packages.mailman python39Packages.mailman-hyperkitty
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
