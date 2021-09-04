From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt: Mark as broken on Aarch64
Date: Sat, 04 Sep 2021 19:24:47 +0000
Message-ID: <136629.c913026804@nixpkgs.nixlore.dev>
In-Reply-To: <136629@nixpkgs.nixlore.dev>
References: <136629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136629#issuecomment-913026804
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about just disabling libfuzzer?
