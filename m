From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorstore: init at 0.1.22
Date: Sat, 20 Aug 2022 16:05:04 +0000
Message-ID: <186656.c1221355986@nixpkgs.nixlore.dev>
In-Reply-To: <186656@nixpkgs.nixlore.dev>
References: <186656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186656#issuecomment-1221355986
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @onny thank you for the input and sorry for the delayed response -- was traveling since Tuesday. I actually looked a little more deeply into `tensorstore` and this package is going to require a more sophisticated `default.nix` to package properly. I am happy to work on this, but may either need to brush up on my knowledge of `bazel` or receive guidance from someone who is more familiar with that build system.
