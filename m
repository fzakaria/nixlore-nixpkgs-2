From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 07:43:41 +0000
Message-ID: <166539.c1084214378@nixpkgs.nixlore.dev>
In-Reply-To: <166539@nixpkgs.nixlore.dev>
References: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539#issuecomment-1084214378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it built:

```
shrinking /nix/store/7ggx4sdpad6smyq9rmrr141q571sxkz2-pcre-mips64el-linux-gnuabi64-8.45/lib/libpcre.so.1.2.13
```
