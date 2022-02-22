From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Tue, 22 Feb 2022 18:19:33 +0000
Message-ID: <160251.c1048082021@nixpkgs.nixlore.dev>
In-Reply-To: <160251@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#issuecomment-1048082021
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @AtilaSaraiva I test your PR this:

```bash
$ nix shell github:AtilaSaraiva/nixpkgs/distrobox#distrobox
```

And it's working very well. I created an Arch container and even X11 applications worked. Thanks for this it's a great addition to NixOS.
