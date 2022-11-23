From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reorder git-and-tools expressions
Date: Wed, 23 Nov 2022 11:39:06 +0000
Message-ID: <202465.c1324923268@nixpkgs.nixlore.dev>
In-Reply-To: <202465@nixpkgs.nixlore.dev>
References: <202465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202465#issuecomment-1324923268
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the log: next I will group all those expressions inside a typical `recurseIntoAttrs` thing.

So you're basically reverting https://github.com/NixOS/nixpkgs/pull/109396?
