From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install mysql-workbench because dependency used older python
Date: Sun, 03 Apr 2022 22:12:58 +0000
Message-ID: <163258.c1086959900@nixpkgs.nixlore.dev>
In-Reply-To: <163258@nixpkgs.nixlore.dev>
References: <163258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163258#issuecomment-1086959900
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bastomiadi unfortunately, you can't :/
You can try replacing it by dbeaver or squirrel sql client, but I know it's not the same.
you can install these with nix or [flatpak](https://flathub.org/apps/search/sql)
I hope this is useful to you ;)
