From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop 5.0.4: error finding yubikey
Date: Wed, 25 Nov 2020 23:28:34 +0000
Message-ID: <104940.c733989809@nixpkgs.nixlore.dev>
In-Reply-To: <104940@nixpkgs.nixlore.dev>
References: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940#issuecomment-733989809
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, apart from using home-manager for user-specific packages (but not yubioath-desktop) and running i3 as window manager, I am not sure there is anything really special on my system. Also, I am mixing in a few app packages from unstable. 

I had some weird electron problems with i3 since the 20.09 upgrade (which have since been fixed upstream) and also getting notifications from notify-osd as dialog boxes instead of passive popups, but that's some minor annoyance I guess.
