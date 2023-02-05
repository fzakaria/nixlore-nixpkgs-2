From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: merge with ffmpeg-full
Date: Sun, 05 Feb 2023 17:43:09 +0000
Message-ID: <211834.c1418199115@nixpkgs.nixlore.dev>
In-Reply-To: <211834@nixpkgs.nixlore.dev>
References: <211834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211834#issuecomment-1418199115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tvheadend: maybe if we built from master instead of latest release.  A quite complex patch is also needed: https://github.com/tvheadend/tvheadend/commit/014bb9505e1d7eb6e37e10931dd89ab3b1a0dc01#diff-8b66bba512ec526b2701a5764adac0f55f955801a0089943ced3c76fcdf65088

(We still default to `ffmpeg_4`.)
