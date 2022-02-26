From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashing on launch
Date: Sat, 26 Feb 2022 16:28:29 +0000
Message-ID: <161944.c1052277014@nixpkgs.nixlore.dev>
In-Reply-To: <161944@nixpkgs.nixlore.dev>
References: <161944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161944#issuecomment-1052277014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have `programs.steam.enable = true;`?

I see some 32 bit errors, but those should be solved by the above setting
