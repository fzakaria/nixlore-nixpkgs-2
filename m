From: "Derpford" <Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GZDoom 4.3.3 -> 4.4.2
Date: Sun, 12 Jul 2020 19:48:04 +0000
Message-ID: <90690.c657267048@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690#issuecomment-657267048
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got back to this. Apparently `zmusic` isn't actually a submodule, which is annoying. I'm told I can pass it in as a `buildInput` instead, so I'll try that next...
