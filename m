From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tailwindcss-language-server
Date: Tue, 06 Dec 2022 13:38:06 +0000
Message-ID: <200244.c1339402133@nixpkgs.nixlore.dev>
In-Reply-To: <200244@nixpkgs.nixlore.dev>
References: <200244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200244#issuecomment-1339402133
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package is already in the nixpkgs
you can install it by 
```shell
nix profile install nixpkgs\#nodePackages.@tailwindcss/language-server
```
