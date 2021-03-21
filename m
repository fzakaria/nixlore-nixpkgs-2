From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: apply patch to prevent SIGILL on aarch64
Date: Sun, 21 Mar 2021 14:38:35 +0000
Message-ID: <117004.c803593779@nixpkgs.nixlore.dev>
In-Reply-To: <117004@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004#issuecomment-803593779
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious: why does the output contain an empty bin directory?

I don't know. It's there on both `x86_64-linux` and `aarch64-linux` but I did not figure out how it is created.
