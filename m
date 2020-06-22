From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Mon, 22 Jun 2020 22:07:47 +0000
Message-ID: <91195.r435307232@nixpkgs.nixlore.dev>
In-Reply-To: <91195@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#pullrequestreview-435307232
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't run the latest changes, but it all looks fine and I trust @flokli as having ran this correctly.

The newly added option (`hardware.deviceTree.name`) may be useful in other situations too.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
