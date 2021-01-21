From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Thu, 21 Jan 2021 17:58:08 +0000
Message-ID: <91218.c764830643@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-764830643
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And now screen sharing ... works?

I did your steps, and got it working for the first time... I'd been trying for months.
Got an error tho for `./xdg-desktop-portal-wlr -l DEBUG` tho:
`[ERROR] - dbus: failed to acquire service name: File exists`
