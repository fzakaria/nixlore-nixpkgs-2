From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM 10,11,12,13,14: add enableZ3 argument
Date: Tue, 08 Mar 2022 21:04:23 +0000
Message-ID: <163314.c1062207099@nixpkgs.nixlore.dev>
In-Reply-To: <163314@nixpkgs.nixlore.dev>
References: <163314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163314#issuecomment-1062207099
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should target staging.

Does this make z3 enter the closure of everything by default on darwin (which uses a llvm stdenv) ?
