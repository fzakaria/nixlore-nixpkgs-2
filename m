From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.5.50499 -> 3.8.6.50504
Date: Sun, 21 May 2023 14:53:46 +0000
Message-ID: <233044.c1556199392@nixpkgs.nixlore.dev>
In-Reply-To: <233044@nixpkgs.nixlore.dev>
References: <233044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233044#issuecomment-1556199392
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The icons need to be exposed in order for desktop environments to find them. That way it will show the insync icon when you put the launcher in the dock or taskbar.

I meant the SystemTrayIcon, they were not working for me.

I am yet to upgrade to 23.05, I hope to do that shortly after the release. So I cannot actually fully test this package apart from running the `./result/bin/insync` for now. If you could test and report if the known bugs are fixed, that'd be great! If not it's not a problem neither, I will give it another short another time!
