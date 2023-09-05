From: "tbidne" <tbidne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package haskellPackages.liquid-fixpoint is marked as broken
Date: Tue, 05 Sep 2023 21:41:30 +0000
Message-ID: <215073.c1707346365@nixpkgs.nixlore.dev>
In-Reply-To: <215073@nixpkgs.nixlore.dev>
References: <215073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215073#issuecomment-1707346365
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the title of this issue -- `rest-rewrite` -- was fixed by https://github.com/NixOS/nixpkgs/pull/244603.

The reproducer -- `liquid-fixpoint` -- however, is still broken (and requires more work to fix).
