From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert GHC pyopenssl workarounds
Date: Wed, 29 Jun 2022 12:06:59 +0000
Message-ID: <179506.c1169900274@nixpkgs.nixlore.dev>
In-Reply-To: <179506@nixpkgs.nixlore.dev>
References: <179506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179506#issuecomment-1169900274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg does not build for `aarch64-darwin`, which is the system type that #179181 was all about.
