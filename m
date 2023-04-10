From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 10 Apr 2023 22:46:28 +0000
Message-ID: <199379.c1502430924@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1502430924
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to 1.7.1 with a personal derivation, seems to build fine, but I'm getting this error after starting a screenshare:
```
[userscript] Did not find 'discord-screenaudio-virtmic', trying again in 100ms
```
There seem to be similar issues reported on their github but I can't seem to find one that works for me, is there any NixOS issue here?
