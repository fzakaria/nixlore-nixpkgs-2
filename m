From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi 19.1 breaks HDMI audio output
Date: Fri, 09 Jul 2021 21:24:44 +0000
Message-ID: <129794.c877464401@nixpkgs.nixlore.dev>
In-Reply-To: <129794@nixpkgs.nixlore.dev>
References: <129794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129794#issuecomment-877464401
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have multiple audio outputs? Long ago on my HTPC I disabled the non HDMI audio (because steam games always choose the wrong output) and 19.1 is working fine over HDMI with that. Maybe `kodi` has selected the wrong audio output?

What do the settings in `kodi` show for selected audio device and what are all the options available?
