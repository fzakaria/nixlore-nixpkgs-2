From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Fri, 08 Jan 2021 22:30:43 +0000
Message-ID: <97883.c757030809@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757030809
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that 2021.01-rc5 works with the cmdline, [and they're most probably releasing next week](https://lists.denx.de/pipermail/u-boot/2021-January/436635.html), we'll sit on that until next week, where we'll be able to update u-boot and fix part of the issue.

Do you know *which* command-line parameter is required? Or is it a combination of some? All? Sorry again for the harsh interrogation. I'd like to say it didn't work on mine either.
