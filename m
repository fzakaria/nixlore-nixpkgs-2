From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toplevel: stdenv.lib -> lib
Date: Sun, 10 Jan 2021 11:33:43 +0000
Message-ID: <108934.c757460938@nixpkgs.nixlore.dev>
In-Reply-To: <108934@nixpkgs.nixlore.dev>
References: <108934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108934#issuecomment-757460938
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should such a change be done treewide whenever you get the chance to?

The end goal is to completely remove `stdenv.lib`. When we perform it treewide it would make sense to split it into several smaller PRs.
