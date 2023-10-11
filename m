From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JetBrains RustRover
Date: Wed, 11 Oct 2023 09:29:31 +0000
Message-ID: <255001.c1757256120@nixpkgs.nixlore.dev>
In-Reply-To: <255001@nixpkgs.nixlore.dev>
References: <255001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255001#issuecomment-1757256120
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this issue as while it isn't currently available in 23.05 without a backport, is available in [nixpkgs-unstable and nixos-unstable](https://nixpk.gs/pr-tracker.html?pr=255283) channels. Keeping it open would probably just cause it to get forgotten about and sit on the already high numbered pile of issues. It'll inevitably find its way into the default release channel whether that's in 23.05 (with a backport), 23.11 or a future release for those that don't want to add those channels.
