From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: use LLVM 12
Date: Sat, 09 Oct 2021 00:29:20 +0000
Message-ID: <141043.c939190167@nixpkgs.nixlore.dev>
In-Reply-To: <141043@nixpkgs.nixlore.dev>
References: <141043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141043#issuecomment-939190167
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay sounds reasonable.

Going on a bit of a tangent now but if you need spidermonkey for polkit, I heard there's now a way to set it up to use duktape instead. Been meaning to look into this, would be nice for cacheless platforms.
