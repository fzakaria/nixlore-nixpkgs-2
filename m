From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: resolve failed wrapping if a plugin has no data path
Date: Thu, 25 Aug 2022 13:26:19 +0000
Message-ID: <186787.c1227257956@nixpkgs.nixlore.dev>
In-Reply-To: <186787@nixpkgs.nixlore.dev>
References: <186787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186787#issuecomment-1227257956
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PedroHLC This isn't a reversion, it's identical in effect to what the other PR does just it doesn't make 2 separate symlink collections that hard enforce the directories exist

I used the term "reversion" since the other PR first proposed this solution, and later I asked to split it in the 2 separate symlinks.

Sorry for the confusion :sweat_smile:
