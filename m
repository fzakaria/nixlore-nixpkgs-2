From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v4l2loopback: incompatible with kernel 6.2.10 (boot hangs)
Date: Wed, 12 Apr 2023 08:16:01 +0000
Message-ID: <225855.c1504856716@nixpkgs.nixlore.dev>
In-Reply-To: <225855@nixpkgs.nixlore.dev>
References: <225855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225855#issuecomment-1504856716
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeep, now it works. Sorry for the disturbance & thanks for the tip:
```
~> uname -a
Linux innodellix 6.2.10 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr  6 10:12:48 UTC 2023 x86_64 GNU/Linux
```
Closing.
