From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Darwin build for cmigemo and skk-dict
Date: Fri, 19 Nov 2021 05:57:34 +0000
Message-ID: <146521.c973776786@nixpkgs.nixlore.dev>
In-Reply-To: <146521@nixpkgs.nixlore.dev>
References: <146521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146521#issuecomment-973776786
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146521` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.cmigemo
- python38Packages.percol
- python39Packages.cmigemo
- python39Packages.percol

  2 packages built:

- cmigemo
- skk-dicts
