From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: location.provider = "geoclue2" / services.geoclue2 is hitting daily limit exceeted
Date: Thu, 28 Jan 2021 18:19:00 +0000
Message-ID: <110031.c769280223@nixpkgs.nixlore.dev>
In-Reply-To: <110031@nixpkgs.nixlore.dev>
References: <110031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110031#issuecomment-769280223
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record I've hit this issues few times in meantime but almost always when I did some reboot, login or restart of the services in the evening of central European time). If that happened I just restarted the service the next day in morning. I think folks living in Americas might be likely more impacted by this (assuming they're more likely to boot at a time when this is down) but I of course don't have any data about that.

It doesn't seem to be that serious issue but certainly I still hope we will be able to get the key from Mozilla and solve it anyway.
