From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Sat, 22 Jan 2022 02:55:48 +0000
Message-ID: <155484.c1019025573@nixpkgs.nixlore.dev>
In-Reply-To: <155484@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#issuecomment-1019025573
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try this again... `--enable-avresample` should only apply to `>=1.0` and `<5.0` now.
