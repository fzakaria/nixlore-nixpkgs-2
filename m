From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 01 Sep 2020 05:06:44 +0000
Message-ID: <91295.c684258813@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-684258813
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, to be honest now I'm kind of regretting that srep. I was very worried about getting this stuff right, so I appreciated the help and figured it was good to encode the fact that it passed shellcheck in the code, and to make sure noone caused a regression there, but now it kind of seems like more trouble than it's worth?
