From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/services/network-filesystems/ipfs: refactor
Date: Wed, 04 Nov 2020 00:13:43 +0000
Message-ID: <102676.c721441545@nixpkgs.nixlore.dev>
In-Reply-To: <102676@nixpkgs.nixlore.dev>
References: <102676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102676#issuecomment-721441545
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good. If you don't mind, I rebased this on top of the common ancestor of master and 20.09, so it can be merged to both branches which I find easier for backporting a few changes in a row.

If you could check the boxing allow maintainers to push to the PR, I can just force push. Otherwise I will just merge this as-is and back port the normal way.
