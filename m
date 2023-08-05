From: "evalgrind" <evalgrind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Sat, 05 Aug 2023 06:01:30 +0000
Message-ID: <245915.c1666404368@nixpkgs.nixlore.dev>
In-Reply-To: <245915@nixpkgs.nixlore.dev>
References: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915#issuecomment-1666404368
X-GitHub-Login: evalgrind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for those who don't want to build the ISO, as a workaround you can also boot into an older version of the ISO (e.g. 23.05) where the specific GRUB commit doesn't exist as this worked for me.
