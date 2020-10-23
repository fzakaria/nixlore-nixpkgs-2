From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: remove qtbase.patch and fix few CRAN packages
Date: Fri, 23 Oct 2020 12:37:44 +0000
Message-ID: <93590.c715315358@nixpkgs.nixlore.dev>
In-Reply-To: <93590@nixpkgs.nixlore.dev>
References: <93590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93590#issuecomment-715315358
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While R 4.0.2 and updated bioconductor already made it into master, the patch for openssl didn't. 

@lblasc, I created a PR for this fix and linked you to it. Maybe we can close this PR and if you have time, you could test the other one?
