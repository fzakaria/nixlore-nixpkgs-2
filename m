From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbsd: 0.11.3 -> 0.11.5
Date: Fri, 18 Feb 2022 17:16:27 +0000
Message-ID: <159492.r887557561@nixpkgs.nixlore.dev>
In-Reply-To: <159492@nixpkgs.nixlore.dev>
References: <159492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159492#pullrequestreview-887557561
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt a good chunk of its reverse-deps:

Result of `nixpkgs-review pr 159492` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- aucatctl
- csmith
- eid-mw
- fwts
- health-check
- hfsprogs
- libbsd
- opendkim
- samba
- signify
- stress-ng
- ustreamer

`aucatctl` runs ok
