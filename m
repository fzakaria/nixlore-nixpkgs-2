From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Tue, 04 Oct 2022 20:20:13 +0000
Message-ID: <194351.c1267531726@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1267531726
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package was previously failing to build in all configurations and is now only failing to build in some configurations, then I'm in favor of merging. Still, it would be nice to get to the bottom of this discrepancy between local builds and ofborg...
