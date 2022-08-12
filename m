From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5,ffmpeg_5-full: cherry-pick IPFS default gateway removal
Date: Fri, 12 Aug 2022 22:20:18 +0000
Message-ID: <186351.c1213560770@nixpkgs.nixlore.dev>
In-Reply-To: <186351@nixpkgs.nixlore.dev>
References: <186351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186351#issuecomment-1213560770
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed this at @mweinelt's request to instead cherry-pick the WIP patch from @dwbuiten and keep the protocol support enabled, just without the default gateway.
