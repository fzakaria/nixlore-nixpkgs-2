From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernels.kernels.linux_xanmod: 5.15.40 -> 5.15.43
Date: Sun, 05 Jun 2022 15:45:03 +0000
Message-ID: <175917.r996017082@nixpkgs.nixlore.dev>
In-Reply-To: <175917@nixpkgs.nixlore.dev>
References: <175917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175917#pullrequestreview-996017082
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@cpcloud can you change line 37 from `yes` to `whenOlder "5.18" yes`
