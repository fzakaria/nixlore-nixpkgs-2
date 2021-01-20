From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Wed, 20 Jan 2021 11:39:55 +0000
Message-ID: <109722.r572135796@nixpkgs.nixlore.dev>
In-Reply-To: <109722@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#pullrequestreview-572135796
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and works. `sudo systemctl restart libvirtd` if you want to skip a full reboot.

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
