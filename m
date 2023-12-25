From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Mon, 25 Dec 2023 10:46:14 +0000
Message-ID: <259976.c1868922946@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1868922946
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dafuq… I tried to find out which sound servers you need by enabling and disabling the pipewire plugins but I found out that you need both the alsa and pulseaudio emulation.
