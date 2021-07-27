From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Tue, 27 Jul 2021 20:12:03 +0000
Message-ID: <123784.c887802654@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-887802654
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With pipewire this Just Works since it has the same functionality built into its pipewire-pulse module.
I will look into pipewire, thank you!

The situation is horrible and I know no way to debug it. I'm not able to switch spotify or firefox or anything to the bluetooth headset, unless I turn the whole card off. Of course I lose the internal microphone so when I have to make a call I need to re-enable it and it automatically switches to the speakers, defeating the purpose of having the headset in the first place.

pavucontrol presents me with fake controls, showing that I can switch the stream to another output but when I try to do it it does literally nothing
