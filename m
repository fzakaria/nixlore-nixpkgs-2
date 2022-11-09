From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build more Vulkan drivers on aarch64-linux
Date: Wed, 09 Nov 2022 11:27:45 +0000
Message-ID: <200356.c1308610037@nixpkgs.nixlore.dev>
In-Reply-To: <200356@nixpkgs.nixlore.dev>
References: <200356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200356#issuecomment-1308610037
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more testing on a Pi4:

Obligatory vkcube:
![cube](https://user-images.githubusercontent.com/386765/200818430-357b8c8b-e6ba-4a49-8cb0-168d7e7aea2d.jpg)

Crash Team Racing is decently playable on RetroArch, but CPU limited most of the time.
![crash](https://user-images.githubusercontent.com/386765/200818359-002b9e93-2d7d-4d1f-965c-7f886444b24d.jpg)

vkquake seems to be decently smooth, but hard to tell with my bad capture card.
![quake](https://user-images.githubusercontent.com/386765/200818450-2515c232-e486-4ab3-a71c-c5743984825f.jpg)
