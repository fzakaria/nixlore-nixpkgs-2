From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 24 Jan 2022 20:49:24 +0000
Message-ID: <99330.c1020533890@nixpkgs.nixlore.dev>
In-Reply-To: <99330@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#issuecomment-1020533890
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run this PR is causing nothing to actually get built for me. That said:

```
$ nix-build $NIXPKGS -A jdt-language-server
/nix/store/gpam4yj0dg9dzd0jy371q0gjd89w9ny9-jdt-language-server-1.7.0
```
