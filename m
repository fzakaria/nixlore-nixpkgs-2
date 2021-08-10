From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Tue, 10 Aug 2021 21:14:46 +0000
Message-ID: <133414.c896320862@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896320862
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logs show a shutdown of the session (is UID 132 your user account?) with something left of Evolution still trying to reach something till the reboot. Does it correspond to anything visible on the screen? How long between trying to reply and the reboot?
