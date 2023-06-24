From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moonraker and optional runtime dependencies
Date: Sat, 24 Jun 2023 04:23:29 +0000
Message-ID: <236834.c1605259696@nixpkgs.nixlore.dev>
In-Reply-To: <236834@nixpkgs.nixlore.dev>
References: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1605259696
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally tested. And your current code seems to work like a charm! I had to still use my `patches` override (because moonraker version is still old), but your patch itself works great. Thank you!
Waiting for it to land into `master` branch.
