From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 15 Jan 2022 20:40:25 +0000
Message-ID: <154308.c1013750694@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1013750694
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Looking for PR or making one was on my TODO list. It looks like zhaofengli beat me to it by a few months :-)

I can't easily test against master right now. However, I agree that the PR brings the binfmt feature that we need (and if it didn't work out, that would be a another bug).

I'm a bit puzzled because I thought that I had looked at master but apparently not: The code was already merged at that time and I didn't see it.

In any case, I think we can close this bug if queezle agrees.
