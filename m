From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: fixes for the systemd units
Date: Mon, 27 Dec 2021 20:40:10 +0000
Message-ID: <152311.c1001744401@nixpkgs.nixlore.dev>
In-Reply-To: <152311@nixpkgs.nixlore.dev>
References: <152311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152311#issuecomment-1001744401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide a NixOS test for the components that you are using? I've only ever used the DHCPv4 server and tests are often used as inspiration, and even more important, make sure your use cases don't get broken.

The change itself looks good to me.  Thanks!
