From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen recording on Plasma/Wayland does not work
Date: Tue, 29 Jun 2021 13:20:25 +0000
Message-ID: <127849.c870593989@nixpkgs.nixlore.dev>
In-Reply-To: <127849@nixpkgs.nixlore.dev>
References: <127849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127849#issuecomment-870593989
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol Currently I'm unable to use Pipewire because I'm relying on some specific functionality from PulseAudio for multi-user playback, and have been using the wlrobs plugin for recording, which is obviously not an option here. I assume it's working in Discord just fine as that's an Electron application (and thus is using XWayland). I don't know about Teams. Maybe the portal service needs a restart, or there's some variable that needs importing into its environment? I'd love to help, but I don't use KDE and have essentially no experience with it.
