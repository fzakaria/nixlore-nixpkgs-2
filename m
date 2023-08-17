From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Thu, 17 Aug 2023 13:04:37 +0000
Message-ID: <249596.c1682251439@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682251439
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the `ffmpeg` error so that other people can find this ticket as well:
```
[AVHWDeviceContext @ 0x24321c0] Error initializing an MFX session: -3.
Device creation failed: -1313558101.
Failed to set value 'qsv=qs@va' for option 'init_hw_device': Unknown error occurred
Error parsing global options: Unknown error occurred
```
