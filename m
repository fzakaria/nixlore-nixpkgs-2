From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Mon, 10 Aug 2020 09:26:54 +0000
Message-ID: <94930.c671252447@nixpkgs.nixlore.dev>
In-Reply-To: <94930@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#issuecomment-671252447
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error stating

```
anonymous function at /home/arsleust/.cache/nixpkgs-review/rev-0d43a96e27f0f905b72c9d786de69e70a21c3565/nixpkgs/pkgs/development/python-modules/scikits-odes/default.nix:1:1 called without required argument 'isPy2'
```

Isn't `isPy2` part of the passthru ?
