From: "tank-trax" <tank-trax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced sound configuration doesn't work in Plasma
Date: Fri, 15 Jul 2022 01:42:41 +0000
Message-ID: <179515.c1185084901@nixpkgs.nixlore.dev>
In-Reply-To: <179515@nixpkgs.nixlore.dev>
References: <179515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179515#issuecomment-1185084901
X-GitHub-Login: tank-trax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Operating System: Debian GNU/Linux 11
KDE Plasma Version: 5.20.5
KDE Frameworks Version: 5.78.0
Qt Version: 5.15.2
Kernel Version: 5.18.0-11.1-liquorix-amd64
OS Type: 64-bit
Processors: 4 × Intel® Core™ i5-3470 CPU @ 3.20GHz
Memory: 11.4 GiB of RAM
Graphics Processor: Mesa DRI Intel® HD Graphics 2500

```
$ pactl info | grep "Server Name"
Server Name: PulseAudio (on PipeWire 0.3.55)
```


Something similar here. I can't place the check mark in **Add virtual output device**

![image](https://user-images.githubusercontent.com/41337033/179129894-01e7c8ab-c292-4ea6-adf1-1eaa556d2b5d.png)

Would be nice to see check boxes as opposed to radio buttons here.... to have two simultaneous output streams is not possible

![image](https://user-images.githubusercontent.com/41337033/179130130-ad20af68-1e40-427f-a522-c64a066baa0f.png)
