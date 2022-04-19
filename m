From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glide: (glide-player) package request: rust gstreamer CLI video player
Date: Tue, 19 Apr 2022 19:11:57 +0000
Message-ID: <163387.c1102995040@nixpkgs.nixlore.dev>
In-Reply-To: <163387@nixpkgs.nixlore.dev>
References: <163387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163387#issuecomment-1102995040
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to package glide and it's building successfully but the timestamps and the progress bar at the bottom aren't working. My progress is at [ouzu@9f31f22](https://github.com/ouzu/nixpkgs/commit/9f31f22817489f0312f0ea39261ff4c6b2687413) if someone else is willing to look into it but I'm not sure how to debug this.

I pulled your branch but it doesn't launch for me. Just the `Add support for display type 'GdkWaylandDisplay'`.
