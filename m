From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Mon, 13 Jul 2020 15:27:42 +0000
Message-ID: <92959.c657627640@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-657627640
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work on my end.
I recall other users having issues in the past, I think it might've been dbus-related?
I want to say that enabling `services.dbus.socketActivated` had an effect, but I can't quite remember if that was the solution.

What window manager are you using, anyhow?
