From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia.powerManagement.enable` doesn't need `hardware.nvidia.prime.offload.enable`
Date: Thu, 11 Nov 2021 09:19:50 +0000
Message-ID: <139630.c966134916@nixpkgs.nixlore.dev>
In-Reply-To: <139630@nixpkgs.nixlore.dev>
References: <139630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139630#issuecomment-966134916
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is fixed by https://github.com/NixOS/nixpkgs/commit/305ea3e9ede5429f2902c1543397cfb60db03e28#diff-28ea4da3a9a595f8bd1a37a555c229f998f3a11b0715ebc5842ba266384eba73
