From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Sun, 10 Dec 2023 17:38:21 +0000
Message-ID: <237537.c1849030300@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1849030300
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Under wayland the taskbar icon is not shown and falls back to the default wayland icon.

Oh I never noticed this since I dont have a task bar :/

> Also when trying to play music I am always hitting the following error and so far the internet could not help me with that.

Hm the gstreamer plugins are in buildInput and working for me. Not sure what causes this issue :(
