From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ffmpeg_5
Date: Fri, 18 Aug 2023 07:11:32 +0000
Message-ID: <231024.c1683458082@nixpkgs.nixlore.dev>
In-Reply-To: <231024@nixpkgs.nixlore.dev>
References: <231024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231024#issuecomment-1683458082
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For root causing, work backwards from around http://git.ffmpeg.org/gitweb/ffmpeg.git/blob/963937e408fc68b5925f938a253cfff1d506f784:/tests/ref/vsynth/vsynth2-rv10.
