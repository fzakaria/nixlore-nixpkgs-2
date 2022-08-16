From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Tue, 16 Aug 2022 17:52:26 +0000
Message-ID: <186899.c1216962649@nixpkgs.nixlore.dev>
In-Reply-To: <186899@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#issuecomment-1216962649
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed that commit, though I still think not setting phases when possible is best practice, so I've kept that change.

Is the commit message too barebones? Maybe it should be `don't set phases when possible`?
