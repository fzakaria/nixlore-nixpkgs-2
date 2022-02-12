From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 8 -> 11
Date: Sat, 12 Feb 2022 13:34:20 +0000
Message-ID: <157413.c1037227475@nixpkgs.nixlore.dev>
In-Reply-To: <157413@nixpkgs.nixlore.dev>
References: <157413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157413#issuecomment-1037227475
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup ofborg still getting the same failure:

```
/nix/store/h6bva8mkj6xfp7za4v3jpp59i58wqs9f-stdenv-linux/setup: eval: line 1359: unexpected EOF while looking for matching `"'
builder for '/nix/store/ylzxfmfq6n8ng7wrdnajnddaa7n1r2pn-graphene-hardened-malloc-11-ld-preload-tests.drv' failed with exit code 2
```
