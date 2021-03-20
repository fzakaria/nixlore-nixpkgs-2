From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Sat, 20 Mar 2021 18:38:03 +0000
Message-ID: <115652.c803441775@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-803441775
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still appears to be broken on `firmware-linux-nonfree-2021-03-15`, which has the upstream fix linked above. This means there is another error causing this - investigating.
