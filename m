From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Tue, 25 Jul 2023 16:19:28 +0000
Message-ID: <244737.c1650146641@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1650146641
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just experienced this issue (sudo not working) after updating to b12803b6d90e2e583429bb79b859ca53c348b39a
I'm also using ZFS

EDIT: after reboot everything works fine. Not sure what actually happened the first time.
