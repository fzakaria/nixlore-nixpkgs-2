From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rccl: 5.4.1 -> 5.4.2
Date: Sun, 15 Jan 2023 11:29:58 +0000
Message-ID: <210818.c1383125430@nixpkgs.nixlore.dev>
In-Reply-To: <210818@nixpkgs.nixlore.dev>
References: <210818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210818#issuecomment-1383125430
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ryantm
Could you please blacklist the ROCm packages noted in #197885? (update script)
Either that or have the bot do them all at once in one PR, because of potential incompatibilities they need to be merged together.
