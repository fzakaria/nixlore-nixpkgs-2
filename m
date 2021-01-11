From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk8: request bump, 8u261 -> 8u271
Date: Mon, 11 Jan 2021 11:18:46 +0000
Message-ID: <108810.c757885872@nixpkgs.nixlore.dev>
In-Reply-To: <108810@nixpkgs.nixlore.dev>
References: <108810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108810#issuecomment-757885872
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an arm64 machine so when Oracle comes back online, I'll look into that.

Do you have the hashes handy by any chance?

[speculation]I suspect the change wrt ARM64 Hard Float is just a renaming since VFP is mandatory in ARMv8, but I'm not sure.
