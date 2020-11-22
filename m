From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inline-c-cpp: Patch to build with llvm
Date: Sun, 22 Nov 2020 22:53:54 +0000
Message-ID: <104640.c731860996@nixpkgs.nixlore.dev>
In-Reply-To: <104640@nixpkgs.nixlore.dev>
References: <104640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104640#issuecomment-731860996
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is a hack in `inline-c-cpp`, but since #104635 this isn't urgent enough to warrant a patch in Nixpkgs.
