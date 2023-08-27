From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire: No sound after connecting to Bluetooth device
Date: Sun, 27 Aug 2023 17:32:25 +0000
Message-ID: <239890.c1694721495@nixpkgs.nixlore.dev>
In-Reply-To: <239890@nixpkgs.nixlore.dev>
References: <239890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239890#issuecomment-1694721495
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now my Bluetooth headset works! But I don't know exactly why. I made a lot of changes since my last comment here:

- Format my hard-drive and re-install NixOS. I used to run both NixOS and Windows 11 (Dual-Boot). However, now I only have NixOS.
- Increased the `stateVersion` due to the re-install.

So I'm still unsure what was the problem and what fixed it. But I will close this issue anyway, since it seems like no one else had the same issue or was able to reproduce it.
