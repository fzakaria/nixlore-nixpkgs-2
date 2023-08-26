From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sat, 26 Aug 2023 19:33:55 +0000
Message-ID: <251494.r1597039630@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#pullrequestreview-1597039630
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the previous update there is probably a bunch of packages that are currently stuck on ffmpeg_4 that might work with ffmpeg_6 again and there is also probably quite a bit of packages that will break with the update, but I don't really know a way of testing this in a good way if the build doesn't just fail right away.
