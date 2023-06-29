From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tailwindcss-language-server
Date: Thu, 29 Jun 2023 22:41:40 +0000
Message-ID: <200244.c1613888369@nixpkgs.nixlore.dev>
In-Reply-To: <200244@nixpkgs.nixlore.dev>
References: <200244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200244#issuecomment-1613888369
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
environment.systemPackages = [ pkgs.nodePackages."@tailwindcss/language-server" ];
```
