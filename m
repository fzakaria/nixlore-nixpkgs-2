From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: enable libzimg
Date: Sat, 01 Jan 2022 03:10:50 +0000
Message-ID: <152960.c1003493932@nixpkgs.nixlore.dev>
In-Reply-To: <152960@nixpkgs.nixlore.dev>
References: <152960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152960#issuecomment-1003493932
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg` and `ffmpeg-full` build for me on macos 10.15 & nixos x86_64. `ffmpeg` on nixos aarch64.

I'd usually worry about the ever increasing size of ffmpeg's closure, but it doesn't look like a huge addition.
