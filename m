From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Tue, 14 Sep 2021 20:06:02 +0000
Message-ID: <137351.r754375203@nixpkgs.nixlore.dev>
In-Reply-To: <137351@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#pullrequestreview-754375203
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

could build julia_16-bin natively and cross to aarch64. native julia passes its tests, cross julia can run --version in qemu.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
