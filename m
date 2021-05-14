From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Fri, 14 May 2021 22:40:45 +0000
Message-ID: <122567.c841536336@nixpkgs.nixlore.dev>
In-Reply-To: <122567@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567#issuecomment-841536336
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this actually works!

Although, I have just read `move-lib64.sh`, and it looks like this bug just shouldn't happen. I am quite puzzled now. Oh well, if it works...

> > I will report this upstream if this is indeed the source of the problem.
> 
> That would be great!

Will do!
