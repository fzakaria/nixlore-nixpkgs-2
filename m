From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Disable bond0 creation by bonding driver
Date: Tue, 22 Feb 2022 15:53:04 +0000
Message-ID: <161281.c1047938204@nixpkgs.nixlore.dev>
In-Reply-To: <161281@nixpkgs.nixlore.dev>
References: <161281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161281#issuecomment-1047938204
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a minimum we should probably have a section on our kernel in the NixOS documentation. We could put there things like notable configuration choices and patches. Of course I'm not asking you to make a big documentation effort here: starting with the fact that we default to 0 bonds is sufficient, I think.
