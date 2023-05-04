From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vscode-extensions: upgrade in batch
Date: Thu, 04 May 2023 10:26:37 +0000
Message-ID: <223308.c1534501499@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308#issuecomment-1534501499
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice but it upgraded `stkb.rewrap` from a stable release to a pre-release in https://github.com/NixOS/nixpkgs/pull/223308/commits/356e4d65ec8769de65b2cbd3384edb76eca81cc6 (https://marketplace.visualstudio.com/items?itemName=stkb.rewrap).

I am not sure if that constitutes an issue for that particular case but it is something to keep in mind to improve your batch.
