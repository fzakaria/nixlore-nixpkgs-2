From: "buxel" <buxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Thu, 02 Nov 2023 14:27:22 +0000
Message-ID: <258487.c1790841233@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1790841233
X-GitHub-Login: buxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your examples! I got it working by using a systemd service unit.

But it is still bugging me... why will it not work with the mount/automount systemd unit? I assume it has nothing to do with this PR, so i might ask for help in the forum if i cannot figure it out 🤞
