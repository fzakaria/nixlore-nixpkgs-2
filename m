From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Wed, 30 Dec 2020 16:38:00 +0000
Message-ID: <107916.c752684258@nixpkgs.nixlore.dev>
In-Reply-To: <107916@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#issuecomment-752684258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark I can start up WoW, but the screen sadly remains black. Audio works. Keybinds on the login screen seem to work as well.

I'm on wayland with amdgpu. Are you applying anything else to your wine prefix? How did you set it up? Just `WINEARCH=win64`?
