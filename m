From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc: 11.2.0 -> 11.3.0" for aarch64-darwin
Date: Thu, 05 May 2022 22:28:36 +0000
Message-ID: <171611.c1119100373@nixpkgs.nixlore.dev>
In-Reply-To: <171611@nixpkgs.nixlore.dev>
References: <171611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171611#issuecomment-1119100373
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I saw that and mentioned it in this PR. I had hoped it would be more easily fixable and/or someone else could step up. I might give it a try tomorrow. I assume GCC 12 has no chance of going in to 22.05 so it would be important to revert if that is in fact unfixable.
