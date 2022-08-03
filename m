From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Wed, 03 Aug 2022 09:31:02 +0000
Message-ID: <181485.c1203710993@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#issuecomment-1203710993
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's not finding libc++abi because it's one of the bootstrap stage clangs?
