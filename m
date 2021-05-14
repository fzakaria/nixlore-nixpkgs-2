From: "joan2937" <joan2937@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Fri, 14 May 2021 17:14:05 +0000
Message-ID: <122993.c841385886@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-841385886
X-GitHub-Login: joan2937
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce 
I have a couple of pure Linux libraries.

- lgpio  access local GPIO - http://abyz.me.uk/lg/lgpio.html
- rgpio  access local and/or remote GPIO via a daemon - http://abyz.me.uk/lg/rgpio.html

They are not as "powerful" as pigpio but may do what you want.
