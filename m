From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Tue, 13 Jun 2023 20:49:06 +0000
Message-ID: <160923.c1590006329@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1590006329
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum wait, I’m very confused, I just rebooted without adding anything and now it works! Not sure what happened…

Also, any idea why we don’t enable `xdgOpenUsePortal = true;` by default?
