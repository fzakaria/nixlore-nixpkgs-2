From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-conduit: unbreak on darwin, remove unused inputs
Date: Sun, 18 Dec 2022 16:33:22 +0000
Message-ID: <206587.c1356832821@nixpkgs.nixlore.dev>
In-Reply-To: <206587@nixpkgs.nixlore.dev>
References: <206587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206587#issuecomment-1356832821
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests only ran on linux. I've linked them to passthru.tests so ofborg can run the tests.

I was able to build the package on both aarch64-darwin and x86_64-darwin
