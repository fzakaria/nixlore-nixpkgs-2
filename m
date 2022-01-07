From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Fri, 07 Jan 2022 07:58:04 +0000
Message-ID: <152321.c1007209712@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1007209712
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight revision: later GHC fails to build with llvm13 and later. But that's a GHC bug, not an llvm/gcc bug afaict.
