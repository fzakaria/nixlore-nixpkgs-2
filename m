From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Always symlink nginx configuration to /etc/nginx/nginx.conf
Date: Thu, 17 Mar 2022 11:38:39 +0000
Message-ID: <164100.c1070822549@nixpkgs.nixlore.dev>
In-Reply-To: <164100@nixpkgs.nixlore.dev>
References: <164100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164100#issuecomment-1070822549
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we had a general-but-unwritten policy to favor **not** expose confusion files to `/etc` unless required for technical reasons.

ping @grahamc who I'm pretty sure has opinions on this.
