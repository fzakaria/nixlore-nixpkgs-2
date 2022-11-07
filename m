From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init module
Date: Mon, 07 Nov 2022 13:14:26 +0000
Message-ID: <199855.c1305600506@nixpkgs.nixlore.dev>
In-Reply-To: <199855@nixpkgs.nixlore.dev>
References: <199855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199855#issuecomment-1305600506
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use this module, yet as of f4ff9c26499a600fcc2459cfc6d8bbc5c1dfc5ea ...

```
nixos-rebuild build --flake .
building the system configuration...
error: The option `services.lighthouse.beacon' is used but not defined.
(use '--show-trace' to show detailed location information)
```
