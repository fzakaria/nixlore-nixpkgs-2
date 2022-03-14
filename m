From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: fix installBootLoader escaping
Date: Mon, 14 Mar 2022 01:31:45 +0000
Message-ID: <164060.c1066247667@nixpkgs.nixlore.dev>
In-Reply-To: <164060@nixpkgs.nixlore.dev>
References: <164060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164060#issuecomment-1066247667
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I have to be more specific
@ofborg test boot.biosCdrom boot.biosUsb boot.ubootExtlinux boot.uefiUsb systemd-boot.basic
