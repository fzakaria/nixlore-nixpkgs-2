From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 24 Apr 2021 09:54:13 +0000
Message-ID: <120453.c826067209@nixpkgs.nixlore.dev>
In-Reply-To: <120453@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#issuecomment-826067209
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120453` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- timeline

It works when i test just the one package.

Use this to test the program:

`nix run nixpkgs-review -c nixpkgs-review pr 120453 -p timeline`
