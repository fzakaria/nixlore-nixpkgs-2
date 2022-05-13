From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 01:45:16 +0000
Message-ID: <172660.r971614151@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#pullrequestreview-971614151
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work @NickCao! 

As a side note, I've always found our driver labeling (stable, production, beta, vulkan_beta) to be very confusing. This doesn't seem to map cleanly onto anything that NVIDIA puts out AFAICT. It seems that NVIDIA uses [a different system](https://docs.nvidia.com/datacenter/tesla/drivers/#lifecycle). But we don't need to fix that in this PR...
