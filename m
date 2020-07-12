From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Sun, 12 Jul 2020 12:51:53 +0000
Message-ID: <92999.c657217966@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-657217966
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if I try to change `nvidiaPersistenced.enable = false;` in the specialisation, I get the following error:
```
error: The option value `hardware.nvidia.nvidiaPersistenced' in `<unknown-file>' is not of type `boolean'.
(use '--show-trace' to show detailed location information)
```
