From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sun, 12 Dec 2021 11:50:18 +0000
Message-ID: <149241.c991883654@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-991883654
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jmbaur. I tested with `shred` and it works great under your pull request. I sent you a PR to have this change in your PR: https://github.com/jmbaur/nixpkgs/pull/1

After that, I'd say we should go with this PR as our fido2luks solution!
