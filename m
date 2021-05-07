From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 07 May 2021 09:02:57 +0000
Message-ID: <117591.c834192076@nixpkgs.nixlore.dev>
In-Reply-To: <117591@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#issuecomment-834192076
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned things up, resulting in the minimum needed for building the working toolchain. Rebased on staging. Moved to llvm 12.

This should hopefully be ready to merge.
