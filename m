From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: 7.93 -> 7.94
Date: Thu, 29 Jun 2023 00:11:10 +0000
Message-ID: <238960.c1612260296@nixpkgs.nixlore.dev>
In-Reply-To: <238960@nixpkgs.nixlore.dev>
References: <238960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238960#issuecomment-1612260296
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz please see <https://github.com/NixOS/nixpkgs/pull/240440> for the cross compilation fix. also consider linking or inlining upstream changelogs into future PRs: it makes it easier for reviewers to spot this sort of thing (dependency changes/mismatches) in advance.
