From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Fri, 14 Jan 2022 10:19:45 +0000
Message-ID: <154347.r852751061@nixpkgs.nixlore.dev>
In-Reply-To: <154347@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#pullrequestreview-852751061
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully rebuilt most packages directly depending on x265 with

`$ nixpkgs-review pr 154347 -p x265 -p ffmpeg -p libheif -p avidemux -p handbrake -p digikam`

---
Result of `nixpkgs-review pr 154347` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- avidemux
- digikam
- ffmpeg
- handbrake
- libheif
- x265

---
avidemux runs fine
