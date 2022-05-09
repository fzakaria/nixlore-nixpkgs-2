From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.26.4 -> 15.29.4
Date: Mon, 09 May 2022 11:33:29 +0000
Message-ID: <172157.c1120982820@nixpkgs.nixlore.dev>
In-Reply-To: <172157@nixpkgs.nixlore.dev>
References: <172157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172157#issuecomment-1120982820
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm figuring out following errors:
```
May 09 13:25:44 nazarewk-krul teamviewerd[2914621]: sh: line 1: su: command not found
May 09 13:25:44 nazarewk-krul teamviewerd[2914620]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
May 09 13:25:44 nazarewk-krul teamviewerd[2914620]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem. 
```
