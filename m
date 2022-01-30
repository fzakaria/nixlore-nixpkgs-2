From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Sun, 30 Jan 2022 15:30:11 +0000
Message-ID: <132655.c1025167886@nixpkgs.nixlore.dev>
In-Reply-To: <132655@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#issuecomment-1025167886
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I just checked again (so much time ago that I was tinkering with this). When I add both drivers, my X server is starting with the Nvidia GPU, which is what I would like to circumvent.
