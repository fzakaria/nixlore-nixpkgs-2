From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.9.1 -> 0.9.1-1
Date: Sun, 27 Feb 2022 03:44:51 +0000
Message-ID: <161848.c1053057850@nixpkgs.nixlore.dev>
In-Reply-To: <161848@nixpkgs.nixlore.dev>
References: <161848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161848#issuecomment-1053057850
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All this release does is [bump the required mtxclient dependency version](https://github.com/Nheko-Reborn/nheko/compare/v0.9.1...v0.9.1-1). We're already building against the updated mtxclient (#161403), so this update is essentially a no-op.
