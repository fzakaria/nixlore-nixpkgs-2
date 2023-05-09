From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 09 May 2023 02:10:09 +0000
Message-ID: <229476.c1539289379@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1539289379
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooted into 6.1.25 and the build is working now. https://github.com/NixOS/nixpkgs/commit/3f8dd842b6c5b1aab5c71ad9feb7acb86cd8e15b is the exact point of the 6.1.26 upgrade, so I set my flake to use https://github.com/NixOS/nixpkgs/commit/d9487020e9c92ababbe6236ce7dd52304a7ba15f
