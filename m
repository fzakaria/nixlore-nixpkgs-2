From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Thu, 02 Nov 2023 15:04:30 +0000
Message-ID: <258487.c1790909780@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1790909780
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> But it is still bugging me... why will it not work with the mount/automount systemd unit? I assume it has nothing to do with this PR , so i may ask for help in the forum if i cannot figure it out 🤞

I know it doesn't work with user mounts and it took me forever to stop trying because it's not documented anywhere.

I really don't see why it wouldn't work with a regular mount unit thought..
