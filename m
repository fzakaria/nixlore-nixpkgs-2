From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd device-timeout settings are not congruent
Date: Wed, 27 Jan 2021 17:14:00 +0000
Message-ID: <110916.c768435992@nixpkgs.nixlore.dev>
In-Reply-To: <110916@nixpkgs.nixlore.dev>
References: <110916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110916#issuecomment-768435992
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 on non-NixOS, how do you signal systemd you updated `/etc/fstab`? I wonder if changing attributes of (already mounted) mountpoints is properly supported there…
