From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 11:08:03 +0000
Message-ID: <120577.c826305759@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#issuecomment-826305759
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rather than have obs-studio and mpv pull in ffmpeg-full where this is enabled by default via 47801af, we should simply enable srt by default in the base ffmpeg.

Where do you draw the line between what goes in the base package, and what goes into full?
