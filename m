From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Tue, 18 May 2021 11:47:42 +0000
Message-ID: <123361.c843101211@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-843101211
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that this is an issue with all llvm package sets we have. Will submit a PR later today.
