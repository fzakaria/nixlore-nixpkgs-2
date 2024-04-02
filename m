From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy touchpad
Date: Tue, 02 Apr 2024 21:58:37 +0000
Message-ID: <118681.c2033175046@nixpkgs.nixlore.dev>
In-Reply-To: <118681@nixpkgs.nixlore.dev>
References: <118681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118681#issuecomment-2033175046
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might actually be related to sleep mode, see this discussion https://gitlab.freedesktop.org/libinput/libinput/-/issues/36 with a fix pushed to libinput 1.12 (I still see some weird touchpad related stuff sometimes, so not sure if it's 100% solved… but it does occur less often than before and in a less dramatic way as the cursor stopped from crossing the whole screen)
