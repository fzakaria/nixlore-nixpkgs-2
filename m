From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix v8 on darwin (partially)
Date: Sun, 06 Feb 2022 20:24:07 +0000
Message-ID: <158316.c1030907218@nixpkgs.nixlore.dev>
In-Reply-To: <158316@nixpkgs.nixlore.dev>
References: <158316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158316#issuecomment-1030907218
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158316` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages failed to build:

- gollum
- rubyPackages.coffee-script
- rubyPackages.execjs
- rubyPackages.github-pages
- rubyPackages.jekyll-coffeescript
- rubyPackages.libv8
- rubyPackages_3_0.coffee-script
- rubyPackages_3_0.execjs
- rubyPackages_3_0.github-pages
- rubyPackages_3_0.jekyll-coffeescript
- rubyPackages_3_0.libv8
- rubyPackages_3_1.coffee-script
- rubyPackages_3_1.execjs
- rubyPackages_3_1.github-pages
- rubyPackages_3_1.jekyll-coffeescript
- rubyPackages_3_1.libv8
- v8
