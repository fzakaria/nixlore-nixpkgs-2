From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Tue, 30 Nov 2021 12:12:47 +0000
Message-ID: <147964.c982578640@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-982578640
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to maintain it so that cachix builds (seems like that was recently broken with llvm). Can we just revert that for aarch64-darwin?
