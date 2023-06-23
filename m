From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xdg-open does not work in steam-run
Date: Fri, 23 Jun 2023 08:11:31 +0000
Message-ID: <237581.c1603901577@nixpkgs.nixlore.dev>
In-Reply-To: <237581@nixpkgs.nixlore.dev>
References: <237581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237581#issuecomment-1603901577
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like a reboot fixed the problem, but somehow we need to enable it by default and tell the user to reboot. Also, another bug in xdgOpenUsePortal made me unable to open images in dolphin, but seems like this has been solved on master so I need to upgrade my system.
