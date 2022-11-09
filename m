From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Wed, 09 Nov 2022 14:33:30 +0000
Message-ID: <199664.c1308856191@nixpkgs.nixlore.dev>
In-Reply-To: <199664@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#issuecomment-1308856191
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lblasc
> Upstream is using llvm15, we should wait for #194634

I found this in section "Compatibility Notes" of the release note,
> - Update the minimum external LLVM to 13

I guess LLVM 15 is not necessary required?
