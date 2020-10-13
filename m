From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 10:20:14 +0000
Message-ID: <98316.c707643532@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-707643532
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems programs for tracker 2 -> 3 migration need the binary 
```
Oct 13 07:32:11 nixos .nautilus-wrapp[1601]: Tracker 2 migration: Couldn't run `tracker3`: Failed to execute child process “tracker3” (No such file or directory)
Oct 13 07:32:11 nixos .nautilus-wrapp[1601]: Connecting to org.freedesktop.Tracker3.Miner.Files
```
