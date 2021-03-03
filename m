From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Wed, 03 Mar 2021 15:54:58 +0000
Message-ID: <106494.c789817707@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-789817707
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rzetterberg,

> As a workaround I created a systemd user service for xfce4-notifyd:

Thanks, I haven't tried this method to make a systemd service before. Is there a way to restrict this to just xfce4 sessions?
