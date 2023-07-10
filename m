From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Mon, 10 Jul 2023 06:00:28 +0000
Message-ID: <238101.c1628291317@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1628291317
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are running an Nvidia graphics card, you can try one of the following workarounds.
> 
>     * Delete Nvidia Cache `~/.cache/nvidia/GLCache`.

This worked for me to get steam launched. Currently testing the beta client
