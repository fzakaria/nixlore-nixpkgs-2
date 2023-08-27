From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Sun, 27 Aug 2023 00:09:09 +0000
Message-ID: <250777.c1694527921@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1694527921
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar could you update your branch with the current changes in upstream? Your main branch is dated by almost six months, and it looks like changes in `ql.nix` has already been resolved through the [PR](https://github.com/NixOS/nixpkgs/pull/248557) that solved the [issue created by me](https://github.com/NixOS/nixpkgs/issues/248317) about a few weeks ago.

About our [previous conversation](https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1690476778), I would like to think that lem is a SBCL-only package - but I could be wrong. I am not sure if the actual maintainers for the project want interoperability between the different compilers. @Sasanidas , what would you like to say over this?
