From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-91-unwrapped: 91.4.0esr -> 91.4.1esr
Date: Sun, 19 Dec 2021 12:22:58 +0000
Message-ID: <151009.c997383241@nixpkgs.nixlore.dev>
In-Reply-To: <151009@nixpkgs.nixlore.dev>
References: <151009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151009#issuecomment-997383241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `firefox-esr-wayland` on x86_64-linux on sway/pipewire.
- [x] YouTube & YouTube Live
- [x] Camera
- [x] Microphone
- [x]  Screensharing (wlroots)

@taku0 I have seen audio playback not working, when you're on Wayland, but don't run Firefox using Wayland. Is that possibly the case for you?
