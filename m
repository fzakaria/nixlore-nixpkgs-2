From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 515.43.04 -> 525.53
Date: Sat, 12 Nov 2022 02:06:51 +0000
Message-ID: <200706.r1177978181@nixpkgs.nixlore.dev>
In-Reply-To: <200706@nixpkgs.nixlore.dev>
References: <200706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200706#pullrequestreview-1177978181
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested both the proprietary and open modules, and I noticed that the firmware compression hack is no longer needed (but still has to be kept around for older version).

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
