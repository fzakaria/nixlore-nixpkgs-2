From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Mon, 24 May 2021 08:21:20 +0000
Message-ID: <123843.c846870765@nixpkgs.nixlore.dev>
In-Reply-To: <123843@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#issuecomment-846870765
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck so far on Wayland. I won't have much time to look at this this week, but I think the next step is to try on an X server. If that works we can verify this patch and merge this, and open a new issue for Wayland?
