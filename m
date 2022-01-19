From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Wed, 19 Jan 2022 00:22:08 +0000
Message-ID: <155484.c1015954791@nixpkgs.nixlore.dev>
In-Reply-To: <155484@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#issuecomment-1015954791
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked back to `master` for testing, `ffmpeg_5` builds with tests passing, macos 10.15, nixos x86_64 & aarch64. (`ffmpeg-full` blocked by a broken `opencv`)
