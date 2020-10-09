From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add sof (modern laptop sound) support for PulseAudio & GNOME
Date: Fri, 09 Oct 2020 19:25:12 +0000
Message-ID: <98470.c706362630@nixpkgs.nixlore.dev>
In-Reply-To: <98470@nixpkgs.nixlore.dev>
References: <98470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98470#issuecomment-706362630
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure which patch is needed for Pulseaudio so we might need to package master like Arch does. But beware of https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1000.
