From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fpc: 3.0.4 -> 3.2.0, add support for aarch64-linux
Date: Thu, 03 Sep 2020 13:45:52 +0000
Message-ID: <97006.c686503017@nixpkgs.nixlore.dev>
In-Reply-To: <97006@nixpkgs.nixlore.dev>
References: <97006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97006#issuecomment-686503017
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but it should be trivial to adapt. I spent quite some time debugging the build because I didn't realize the "sed" was having unintended side-effects. Do you think the PR is okay as-is?
