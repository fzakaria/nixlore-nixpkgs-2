From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm prettier
Date: Mon, 15 Nov 2021 19:12:50 +0000
Message-ID: <126804.c969231751@nixpkgs.nixlore.dev>
In-Reply-To: <126804@nixpkgs.nixlore.dev>
References: <126804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126804#issuecomment-969231751
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be no `bin/prettier` in the package, at least not for the `nodejs-16_x.nodePackages` on `nixpkgs-unstable`:

```sh
$ ls -F /nix/store/lajmk0widqbg8g7q6xhxjv9pfjmxfkjj-prettier-2.4.1
lib/
```
