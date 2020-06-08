From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: inherit src/version from ffmpeg
Date: Mon, 08 Jun 2020 13:26:47 +0000
Message-ID: <89786.c640601986@nixpkgs.nixlore.dev>
In-Reply-To: <89786@nixpkgs.nixlore.dev>
References: <89786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89786#issuecomment-640601986
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we have two ffmpeg implementations in the first place?

I have no idea.

I'm only interested in `ffmpeg_4` but I've been bumping `ffmpeg_2_8` and `ffmpeg-full` so they aren't left behind.

With this all I'm doing is removing the need to bump it in two  places.
