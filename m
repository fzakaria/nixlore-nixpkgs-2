From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Tue, 11 May 2021 17:04:40 +0000
Message-ID: <122605.c838837774@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-838837774
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some resources regarding this:
- Motivation: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-820507505
- Related Sway issue: https://github.com/swaywm/sway/issues/5732
- Sway wiki: https://github.com/swaywm/sway/wiki#gtk-applications-take-20-seconds-to-start
- Arch Linux: https://github.com/archlinux/svntogit-community/blob/66721051a7e529a909927df2e7d61f27ac127d58/trunk/50-systemd-user.conf
  - Discussion: https://bugs.archlinux.org/task/63021
- systemd's generic equivalent for X11: https://github.com/systemd/systemd/blob/dfc637d0ff756889e8e5b7cb4ec991eb06069aa1/xorg/50-systemd-user.sh
