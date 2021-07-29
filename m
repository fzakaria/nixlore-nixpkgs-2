From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest stable and unstable sees sporadic reboots with watchdog enabled
Date: Thu, 29 Jul 2021 07:56:32 +0000
Message-ID: <131920.c888889311@nixpkgs.nixlore.dev>
In-Reply-To: <131920@nixpkgs.nixlore.dev>
References: <131920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131920#issuecomment-888889311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how just applying this CVE patch could cause this regression, and if it were, how it's a NixOS-specific issue.

Is there anything suspicious in the logs? Are other distros running into this too, and maybe there's an upstream issue for it?
