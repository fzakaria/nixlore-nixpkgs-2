From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Sun, 06 Feb 2022 17:44:51 +0000
Message-ID: <158025.c1030880108@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030880108
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works on both my main system and my test/old system. The new VM test (https://github.com/NixOS/nixpkgs/pull/158027) does also work.

It seems like there must be some other settings that can break things.

> I've tried with that setting too now(in addition to my home-manager settings), and I still can't log in =(

Thanks, it was worth a try and good to know that this doesn't fix this particular issue either.
