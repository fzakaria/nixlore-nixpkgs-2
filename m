From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.0 -> 29.1.1
Date: Thu, 08 Apr 2021 13:45:25 +0000
Message-ID: <118798.c815837618@nixpkgs.nixlore.dev>
In-Reply-To: <118798@nixpkgs.nixlore.dev>
References: <118798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118798#issuecomment-815837618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118798` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- palemoon

----

Not sure if output splitting would be useful here.
```
palemoon: Ask if output path include (38.8M) could be split with outputs = [ ... "dev" ];
palemoon: Ask if output path lib (166.7M) could be split with outputs = [ ... "lib" ];
```
