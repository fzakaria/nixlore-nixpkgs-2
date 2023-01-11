From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ffmpeg-full can't start anymore: undefined symbol: pw_stream_get_time_n
Date: Wed, 11 Jan 2023 01:45:07 +0000
Message-ID: <210092.c1378136471@nixpkgs.nixlore.dev>
In-Reply-To: <210092@nixpkgs.nixlore.dev>
References: <210092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210092#issuecomment-1378136471
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems like I needed to upgrade my whole (9 months old) system, including pipewire. I'm not sure if there is a way to also make it work with older pipewire… (or at least fail gracefully) but in case of doubts let's close the issue.
