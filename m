From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-nondeterminism: file to propagatedBuildInput
Date: Mon, 28 Jun 2021 03:13:47 +0000
Message-ID: <128474.c869306693@nixpkgs.nixlore.dev>
In-Reply-To: <128474@nixpkgs.nixlore.dev>
References: <128474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128474#issuecomment-869306693
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested my local derivation that uses the script in _postFixupPhase_ with my patch and it works correctly now.
