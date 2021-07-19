From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] containerd: 1.5.1 -> 1.5.2
Date: Mon, 19 Jul 2021 00:30:19 +0000
Message-ID: <130579.c882143070@nixpkgs.nixlore.dev>
In-Reply-To: <130579@nixpkgs.nixlore.dev>
References: <130579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130579#issuecomment-882143070
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to backport the most recent firecracker bump too, as it fixes the aarch64 hash. I've tagged #130320.
