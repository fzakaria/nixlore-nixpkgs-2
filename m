From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix SUNDIALS for macOS M1
Date: Mon, 28 Mar 2022 15:49:07 +0000
Message-ID: <166093.c1080819783@nixpkgs.nixlore.dev>
In-Reply-To: <166093@nixpkgs.nixlore.dev>
References: <166093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166093#issuecomment-1080819783
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty common fix required to support building on M1 devices.

Previous applications of this fix: 

- https://github.com/NixOS/nixpkgs/pull/128606
- https://github.com/NixOS/nixpkgs/pull/158992
- https://github.com/NixOS/nixpkgs/pull/165765

Is there perhaps a way to enable this globally for M1 devices?
