From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda nixos test: fix hello world program
Date: Sun, 28 Mar 2021 15:09:02 +0000
Message-ID: <116677.c808909741@nixpkgs.nixlore.dev>
In-Reply-To: <116677@nixpkgs.nixlore.dev>
References: <116677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116677#issuecomment-808909741
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Add this test to `passthru.tests` for agda and the standard library

That would be great IMO too.



> I'd vote for leaving this as is and getting it merged quicker so that the test starts working again

The aarch64 test fails from some reason:

https://logs.nix.ci/?key=nixos/nixpkgs.116677&attempt_id=f8cfcca8-6c4f-4b45-8cc9-b8265d493f61
