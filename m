From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sun, 12 Feb 2023 21:37:58 +0000
Message-ID: <215551.c1427138924@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1427138924
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noisersup the macOS issue is fixed by:
https://gitlab.com/nirs/blkhash/-/merge_requests/86

It can be useful to test this change with commit 389fbcf1a4906cb4987feb8b4f524f1cb947309c
to verify that it also builds via Nix before I merge this MR.
