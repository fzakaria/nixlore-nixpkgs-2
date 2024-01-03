From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Wed, 03 Jan 2024 10:37:00 +0000
Message-ID: <252015.r1801751327@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#pullrequestreview-1801751327
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've pushed an improved solution for the rpath problem. What remains to be done is testing the builds (which I've kicked off) and updating the patch for llvmPackages_git which ought not to be forgotten.
