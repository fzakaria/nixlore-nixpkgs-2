From: "hnry" <hnry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium based browsers segfault under video playback
Date: Tue, 01 Aug 2023 16:50:12 +0000
Message-ID: <246605.c1660730915@nixpkgs.nixlore.dev>
In-Reply-To: <246605@nixpkgs.nixlore.dev>
References: <246605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246605#issuecomment-1660730915
X-GitHub-Login: hnry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional info: 
- Happens on twitch.tv (same steps as above)
- Does not happen on Firefox
- **No issues on vivaldi !**
- Using kde/wayland, but all browsers are x11 since chromium based browsers can't do hw accel under wayland+nvidia (afaik).
