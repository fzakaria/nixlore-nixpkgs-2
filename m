From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Tue, 11 Jul 2023 17:20:30 +0000
Message-ID: <240048.c1631202789@nixpkgs.nixlore.dev>
In-Reply-To: <240048@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#issuecomment-1631202789
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to have this outside the `services.pipewire` module, as these are not official Pipewire tools.
