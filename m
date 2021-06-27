From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: regular segfaults
Date: Sun, 27 Jun 2021 09:52:26 +0000
Message-ID: <127413.c869134761@nixpkgs.nixlore.dev>
In-Reply-To: <127413@nixpkgs.nixlore.dev>
References: <127413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127413#issuecomment-869134761
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you're using amdgpu then #126771 might potentially be related (I have no recent enough AMD GPU so I have no idea what happens but after reading a notification it occurred to me that this could be related)

Nope, I'm using an Intel GPU.

I did a system update today and now I'm using latest wlroots with sway 1.6.1 (and also a newer Kernel and `libdrm` version), so let's see how this goes :) 

If I don't have this problem for let's say 10 days, I'll consider it fixed.
