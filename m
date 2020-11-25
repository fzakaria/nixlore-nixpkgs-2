From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Wed, 25 Nov 2020 22:43:30 +0000
Message-ID: <104553.c733977838@nixpkgs.nixlore.dev>
In-Reply-To: <104553@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#issuecomment-733977838
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt my system into this with all compat layers enabled (alsa, jack, pulse) and so far everything is working great except telegram-desktop which complains about timeouts when connecting to pulse streams.
