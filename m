From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Mon, 31 Mar 2025 14:31:47 +0000
Message-ID: <191620.c2766431905@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2766431905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is a problem of the breeze theme?



> But the error still shows before the computer shuts down.

Do you have any filesystems mounted via eg luks that nixos isn't aware off and that isn't in the fstab?

> No matter what theme I set

Did you try setting none, so not setting the option at all?

What graphics system do you have?
