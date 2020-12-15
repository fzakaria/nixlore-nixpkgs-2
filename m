From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: fix impurity which breaks gopass after 'nix-store --gc'
Date: Tue, 15 Dec 2020 14:03:52 +0000
Message-ID: <106881.c745305356@nixpkgs.nixlore.dev>
In-Reply-To: <106881@nixpkgs.nixlore.dev>
References: <106881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106881#issuecomment-745305356
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand ... not sure about some of the design decisions being taken there.

Honestly the only reason I use `gopass` rather than `pass` is for the auto-search functionality.

It if gets much more uphill with `gopass` I may try filing pull requests with `pass` or forking :P
