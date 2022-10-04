From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Tue, 04 Oct 2022 21:09:39 +0000
Message-ID: <194351.c1267581617@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1267581617
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what is the current protobuf version and what are the wandb protobuf version constraints? Are there any backwards compatibility issues such that we should  be specifying a different protobuf version instead of relaxing the constraints?
