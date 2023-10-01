From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Sun, 01 Oct 2023 21:55:53 +0000
Message-ID: <240048.c1742214253@nixpkgs.nixlore.dev>
In-Reply-To: <240048@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#issuecomment-1742214253
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... Maybe `programs.pipewire-filters.{rnnoise,deepfilter}`? It's not like the modules are usable with pulseaudio or alsa...
