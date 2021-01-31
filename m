From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: libvpx >= 1.8 drops some formats
Date: Sun, 31 Jan 2021 03:52:14 +0000
Message-ID: <111172.c770320891@nixpkgs.nixlore.dev>
In-Reply-To: <111172@nixpkgs.nixlore.dev>
References: <111172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111172#issuecomment-770320891
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I was using it because it was listed as a requirement of [ovito](https://www.ovito.org/) a couple of years ago when I first packaged it (I filed this bug in order to submit the ovito package). After your message, I looked into it, and I see it was [switched to ffmpeg last year](https://gitlab.com/stuko/ovito/-/commit/8ab8e07b3a124bf47d80a3278662c5a91cedae8f). I'll update and switch it over. :+1:
