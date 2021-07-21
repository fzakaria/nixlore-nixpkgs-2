From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire doesn't see Intel HD audio Alsa PCM devices
Date: Wed, 21 Jul 2021 23:06:45 +0000
Message-ID: <130970.c884553628@nixpkgs.nixlore.dev>
In-Reply-To: <130970@nixpkgs.nixlore.dev>
References: <130970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130970#issuecomment-884553628
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, after kernel upgrade to 5.12.17 (from .14) everything is where it should be, still with pipewire v0.3.31

I guess it might have been an Alsa issue after all.
