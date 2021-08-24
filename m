From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Tue, 24 Aug 2021 14:16:32 +0000
Message-ID: <135557.c904683016@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-904683016
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ the issue is unique to units which are created totally by the module system.
