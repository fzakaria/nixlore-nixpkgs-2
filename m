From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 26.3 -> 27.1
Date: Thu, 20 Aug 2020 15:12:08 +0000
Message-ID: <95169.c677725765@nixpkgs.nixlore.dev>
In-Reply-To: <95169@nixpkgs.nixlore.dev>
References: <95169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95169#issuecomment-677725765
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 27 breaks some modes/packages.
I tried to install emacs 26, but got:
```
nix-env -iA nixos.emacs26
installing 'emacs-27.1'
```
