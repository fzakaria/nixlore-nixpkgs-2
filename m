From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: move common implementation to generic.nix
Date: Sat, 23 Sep 2023 21:26:58 +0000
Message-ID: <256961.c1732412874@nixpkgs.nixlore.dev>
In-Reply-To: <256961@nixpkgs.nixlore.dev>
References: <256961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256961#issuecomment-1732412874
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR but doing something like this have been discussed by the go maintainer previously and decided against.

With the distpack changes in 1.21 I'm planning to revisit that decision in a few months after we remove 1.20 and earlier.
