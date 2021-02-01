From: "nixin72" <nixin72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wally-cli hangs and makes keyboard unresponsive
Date: Mon, 01 Feb 2021 14:48:01 +0000
Message-ID: <111199.c770911065@nixpkgs.nixlore.dev>
In-Reply-To: <111199@nixpkgs.nixlore.dev>
References: <111199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111199#issuecomment-770911065
X-GitHub-Login: nixin72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, once I figured out how to add packages from unstable so I could add this line, it worked fine! Thank you so much, sorry for the trouble. 

I think it should probably be specified somewhere that the wally package relies on this one though, because I didn't realize I was missing anything and looking back now, I don't see anything mentioning the `zsa-udev-rules` package.
