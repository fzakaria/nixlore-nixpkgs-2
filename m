From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: 3.25.3 -> 3.26.2
Date: Mon, 03 Apr 2023 11:09:09 +0000
Message-ID: <224368.c1494126620@nixpkgs.nixlore.dev>
In-Reply-To: <224368@nixpkgs.nixlore.dev>
References: <224368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224368#issuecomment-1494126620
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build cmakeMinimal
(Building `cmake` fails on Darwin due to timeout while building LLVM, but `cmakeMinimal` should work)
