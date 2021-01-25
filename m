From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Mon, 25 Jan 2021 21:32:28 +0000
Message-ID: <110365.c767126632@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-767126632
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rnhmjoj for the suggestions. That looks cleaner than my workaround.

@tadeokondrak: Your attempt looks very nice, since it doesn’t rely on hacks (environment variables) like mine, thank you! It worked when I tried it with a basic setup in vsedit, however I didn’t yet have the time to test it with mpv or in more depth. Do you want to open a new PR for your implementation?
