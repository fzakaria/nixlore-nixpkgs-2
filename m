From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ferium: 4.1.5 -> 4.1.8
Date: Thu, 21 Jul 2022 01:45:05 +0000
Message-ID: <182275.r1045841397@nixpkgs.nixlore.dev>
In-Reply-To: <182275@nixpkgs.nixlore.dev>
References: <182275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182275#pullrequestreview-1045841397
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apologies for being so pedantic, but do you mind reordering them to:
1. bumping the package
2. installing the shell completions
3. adding yourself as a maintainer

My reasoning for this is that the bump is the main reason for this PR, the shell completions change the package, and the addition of a maintainer doesn't change the package. Thanks!
