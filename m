From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: cleanup and improve metrics of `fetchzip`, fix a bug in `fetchRepoProject`
Date: Sun, 06 Aug 2023 07:22:11 +0000
Message-ID: <247375.c1666754373@nixpkgs.nixlore.dev>
In-Reply-To: <247375@nixpkgs.nixlore.dev>
References: <247375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247375#issuecomment-1666754373
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, apparently this works for simple `nix-env -qaP`, but makes things worse for haskell and python package sets.
