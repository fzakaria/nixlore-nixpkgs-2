From: "ddorn" <ddorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Mon, 14 Dec 2020 09:37:56 +0000
Message-ID: <89118.c744312829@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-744312829
X-GitHub-Login: ddorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging ! I've been looking forward to this for some time !

@teto I have a binding in my i3 config for `kill -s USR1 $(pidof deadd-notification-center)` on Mod+shift+enter, it seems to do the job quite well, though it's not a toggle in the systray.
