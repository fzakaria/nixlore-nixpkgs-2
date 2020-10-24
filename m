From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin/update: fix
Date: Sat, 24 Oct 2020 11:40:17 +0000
Message-ID: <98338.r516271290@nixpkgs.nixlore.dev>
In-Reply-To: <98338@nixpkgs.nixlore.dev>
References: <98338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98338#pullrequestreview-516271290
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested OK, checked key.

```
nix-shell maintainers/scripts/update.nix --argstr package firefox-bin-unwrapped
```

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
