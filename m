From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: file to propagatedBuildInput
Date: Tue, 29 Jun 2021 21:08:57 +0000
Message-ID: <128474.c870918613@nixpkgs.nixlore.dev>
In-Reply-To: <128474@nixpkgs.nixlore.dev>
References: <128474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128474#issuecomment-870918613
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this is an approved approach (much simpler) rather than changing the usage of `file` to be directly referencing the /nix/store path.
TY everyone on the review.
