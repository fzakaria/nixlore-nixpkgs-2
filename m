From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Wed, 09 Sep 2020 17:07:38 +0000
Message-ID: <96414.c689698580@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-689698580
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq There isn't any - Nomad for the most part expects people to be using binary builds produced via HashiCorp's release infrastructure. The only exceptions to that are the Debian, Void, and Nix packages that I've seen.

The commit references this PR, so I don't think we really need to amend it into there tbh.
