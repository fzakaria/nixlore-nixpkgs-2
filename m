From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 20:15:28 +0000
Message-ID: <135828.c928235793@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928235793
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though this does kind of show I should continue pushing 
forward in making UEFI the default happy path on ARM.

Please do, and best of luck. (absolutely zero sarcasm intended, just in case)

> The change is for the ACPI tables; they're doing the equivalent change that a DT-based solution would.

Yeah, I know. My point isn't that they do this, my point is that *they don't do anything else*, which would indicate this change is enough.
