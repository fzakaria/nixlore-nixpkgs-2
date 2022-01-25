From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: fix #146169
Date: Tue, 25 Jan 2022 21:47:51 +0000
Message-ID: <156697.c1021640421@nixpkgs.nixlore.dev>
In-Reply-To: <156697@nixpkgs.nixlore.dev>
References: <156697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156697#issuecomment-1021640421
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would really like a `--no-interactive` flag (see https://docs.python.org/3/library/argparse.html, search `--no-foo` in the page, can't seem to link the header directly)

Agreed. The `--no-interactive` flag should take precedence over the `--interactive` flag.
