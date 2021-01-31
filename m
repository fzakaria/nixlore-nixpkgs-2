From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Sun, 31 Jan 2021 17:09:08 +0000
Message-ID: <111330.r579914234@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#pullrequestreview-579914234
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's a huge list of CVEs with no hope of being fixed upstream. With ffmpeg being pretty much a drop in replacement,  makes sense to start the process of phasing out its usage.

Reviewed-by: twhitehead <twhitehead@users.noreply.github.com>
