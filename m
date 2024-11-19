From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 19 Nov 2024 22:56:39 +0000
Message-ID: <260754.c2486918234@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2486918234
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerRockWolf I am currently trying to set this up, since I was still not able to get UEFI boot to work.

@sydneymeyer have you ever seen this screen?
![edk2_setup_screen](https://github.com/user-attachments/assets/482c8d16-3eca-4222-98da-044e35f39e33)
I dunno why but this is driving me crazy, it looks like the pi is doing something with the installer, i can also interact with it on the first screen but after that it is just a black image, but the background lighting stays on. I event tried custom isos, maybe i will try the graphical installer since I've only tried headless so far.

But I am just so confused the instructions and what is supposed to happen are so straight forward but for some reason I am stuck at step 1 with very little options to debug, as I don't think there is any logging happening at that level
