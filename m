From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Sun, 30 Jun 2024 05:43:14 +0000
Message-ID: <220204.c2198442408@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2198442408
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, should be targeting staging given the number of rebuilds.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
