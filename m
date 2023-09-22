From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-helper
Date: Fri, 22 Sep 2023 00:18:22 +0000
Message-ID: <256456.c1730523866@nixpkgs.nixlore.dev>
In-Reply-To: <256456@nixpkgs.nixlore.dev>
References: <256456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256456#issuecomment-1730523866
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in nixpkgs-unstable

```
$ date --rfc-2822 --utc
Fri, 22 Sep 2023 00:16:54 +0000
$ nix build nixpkgs-unstable#vulkan-helper && echo it works!
it works!
```
