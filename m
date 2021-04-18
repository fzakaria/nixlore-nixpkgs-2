From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Remove CONFIG_BLK_DEV_RAM=y (remove /dev/ram* devices)
Date: Sun, 18 Apr 2021 21:05:04 +0000
Message-ID: <119770.c822061273@nixpkgs.nixlore.dev>
In-Reply-To: <119770@nixpkgs.nixlore.dev>
References: <119770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119770#issuecomment-822061273
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm still thinking this change is good overall, I mainly wanted to see the historical reason for the change, to see if it could be breaking exotic uses. It still feels unlikely.
