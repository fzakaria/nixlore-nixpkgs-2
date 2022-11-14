From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Mon, 14 Nov 2022 21:09:47 +0000
Message-ID: <197501.c1314383237@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1314383237
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are we missing a dependency. An attempt to play a video message ends in:
```
(headlines:633001): GStreamer-Play-ERROR **: 22:08:22.935: GstPlay: 'playbin' element not found, please check your setup
fish: Job 1, 'headlines' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
