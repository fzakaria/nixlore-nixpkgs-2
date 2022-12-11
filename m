From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resilio: support secret files
Date: Sun, 11 Dec 2022 13:58:43 +0000
Message-ID: <125803.c1345562007@nixpkgs.nixlore.dev>
In-Reply-To: <125803@nixpkgs.nixlore.dev>
References: <125803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125803#issuecomment-1345562007
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this PR broke the config for people not using sharedFolders config. I have a PR to fix that: #205633

And it seems do does @jcumming
