From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: fix for darwin sandbox
Date: Tue, 22 Feb 2022 11:05:00 +0000
Message-ID: <151247.c1047680604@nixpkgs.nixlore.dev>
In-Reply-To: <151247@nixpkgs.nixlore.dev>
References: <151247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151247#issuecomment-1047680604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff in this PR doesn't seem like it will make maintenance noticeably more difficult, so I hope we can just go on without tension around this.  (Though yes, generally it can be difficult to handle platform-specific issues, as naturally most people are only interested in some of the platforms.)
