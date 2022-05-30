From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: Remove the video driver
Date: Mon, 30 May 2022 09:53:27 +0000
Message-ID: <175445.c1140949169@nixpkgs.nixlore.dev>
In-Reply-To: <175445@nixpkgs.nixlore.dev>
References: <175445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175445#issuecomment-1140949169
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just remove the vmware driver entirely, it works fine with `modesetting`.
