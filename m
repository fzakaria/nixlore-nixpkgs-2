From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Fri, 22 Jan 2021 22:47:30 +0000
Message-ID: <109722.c765729100@nixpkgs.nixlore.dev>
In-Reply-To: <109722@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#issuecomment-765729100
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yup, thanks for the heads up @mohe2015!
Verified the rebased package still builds and the binary runs.
I think this can be merged now (given it fixes a bug, and several people have verified it works)
