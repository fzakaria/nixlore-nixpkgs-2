From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm 15, 16: add zstd support
Date: Wed, 13 Dec 2023 18:32:58 +0000
Message-ID: <238866.c1854505027@nixpkgs.nixlore.dev>
In-Reply-To: <238866@nixpkgs.nixlore.dev>
References: <238866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238866#issuecomment-1854505027
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SaltyKitKat, I'm sorry this was dropped.

Now that #258614 is merged can you please update this PR to apply the same changes to `llvmPackages_17` and `llvmPackages_git`?

I'll try to rebase and test that these changes are still good when applied to up-to-date `staging` today evening; if everything builds we can merge this.
