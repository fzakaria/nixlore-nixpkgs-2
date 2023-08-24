From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 14:11:59 +0000
Message-ID: <251115.c1691762179@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691762179
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that removing the hyprland patch and just using the experimental dispatcher works with the systemd service, too since we're not introducing out of scope binary commands into code.
