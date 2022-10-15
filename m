From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSD DNSSec broken after BIND 9.18.0
Date: Sat, 15 Oct 2022 12:22:09 +0000
Message-ID: <169442.c1279734651@nixpkgs.nixlore.dev>
In-Reply-To: <169442@nixpkgs.nixlore.dev>
References: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442#issuecomment-1279734651
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd[1]: Started DNSSEC key rollover.
nsd-dnssec-start[492709]: /nix/store/57fladh8c6dnzcva1fy7qq9wik5vw0bq-unit-script-nsd-dnssec-start/bin/nsd-dnssec-start: line 7: /nix/store/3h8ayi2ksj6kmfxb1qj8f2wj06a1jiay-bind-9.18.7/bin/dnssec-keymgr: No such file or directory
systemd[1]: nsd-dnssec.service: Main process exited, code=exited, status=127/n/a`

I would be happy to test.
