From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.8.9 -> 1.9.2
Date: Wed, 12 Oct 2022 10:38:58 +0000
Message-ID: <192118.c1275954924@nixpkgs.nixlore.dev>
In-Reply-To: <192118@nixpkgs.nixlore.dev>
References: <192118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192118#issuecomment-1275954924
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the PR now and got:
```
error: hash mismatch in fixed-output derivation '/nix/store/29kbhq107icdgycx918s03jf425d33rc-source.drv':
         specified: sha256-9dY8Krni+WI2zLo3qFAQ+0xoGgOVjPRWHTymlYInoQA=
            got:    sha256-2l90fs4/RTdcezf0dj8uNDJFvDw9nW9oxlskWPuG4rI=
```
