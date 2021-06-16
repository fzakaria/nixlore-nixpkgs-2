From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Wed, 16 Jun 2021 16:58:22 +0000
Message-ID: <123843.c862550232@nixpkgs.nixlore.dev>
In-Reply-To: <123843@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#issuecomment-862550232
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it seems that the wayland issue is not caused by this patch, can it be merged? Compiling with wayland support can be addressed separately.

I think this will also need to be backported to 21.05.
