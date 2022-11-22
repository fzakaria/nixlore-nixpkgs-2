From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HandBrake: missing GStreamer dependency library when previewing an encode
Date: Tue, 22 Nov 2022 04:51:53 +0000
Message-ID: <191934.c1323060582@nixpkgs.nixlore.dev>
In-Reply-To: <191934@nixpkgs.nixlore.dev>
References: <191934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191934#issuecomment-1323060582
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launching it from the command line also reveals this:
```console
$ ghb 
** Message: 12:49:25.242: Couldn't initialize gstreamer. Disabling live preview.
```

I haven't used handbrake in ages, so I'm probably not going to be looking at this any time soon.
