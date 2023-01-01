From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: disable pipewireSupport in mpv to fix segfault
Date: Sun, 01 Jan 2023 16:25:27 +0000
Message-ID: <208641.c1368481117@nixpkgs.nixlore.dev>
In-Reply-To: <208641@nixpkgs.nixlore.dev>
References: <208641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208641#issuecomment-1368481117
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't pipewire opt-in? I'm on NixOS/GNOME, where pulseaudio is enabled by default. I think we should make the defaults work first.
