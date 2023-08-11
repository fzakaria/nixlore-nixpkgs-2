From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs installation media seems broken
Date: Fri, 11 Aug 2023 14:59:38 +0000
Message-ID: <243080.c1674929300@nixpkgs.nixlore.dev>
In-Reply-To: <243080@nixpkgs.nixlore.dev>
References: <243080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243080#issuecomment-1674929300
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of something spawning on a different screen, I don't believe this to be the case. I don't see systemd starting up or anything. Also the laptop only has one screen.

There is a white underscore top left which is there when all the ISOs start, and it goes away when the Grub "select your boot option" screen pops up. I assume it's just some kind of loading screen for the boot process. With the broken ISO, it just stops there, and doesn't seem to do anything else.
