From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cwcwidth: fix tests on darwin
Date: Tue, 23 Nov 2021 03:29:42 +0000
Message-ID: <147068.c976132075@nixpkgs.nixlore.dev>
In-Reply-To: <147068@nixpkgs.nixlore.dev>
References: <147068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147068#issuecomment-976132075
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 147068` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.bpython
- python39Packages.bpython

  2 packages failed to build:

- python38Packages.curtsies
- python39Packages.curtsies

  2 packages built:

- python38Packages.cwcwidth
- python39Packages.cwcwidth
