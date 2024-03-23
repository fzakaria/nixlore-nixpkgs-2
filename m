From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-ectool: init at unstable-2022-12-03
Date: Sat, 23 Mar 2024 01:32:43 +0000
Message-ID: <252167.c2016282567@nixpkgs.nixlore.dev>
In-Reply-To: <252167@nixpkgs.nixlore.dev>
References: <252167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252167#issuecomment-2016282567
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The repo https://github.com/DHowett/framework-ec was last updated Dec 3, 2022 and on the [creator's website](https://www.howett.net/projects/framework-ec-suite/) he says
> 
> > * A fork of the Chromium project’s `ectool` ([ DHowett/fw-ectool](https://github.com/DHowett/fw-ectool) ), which implements the MEC LPC protocol. It only works on Linux. Discontinued.
> > * An upstream [pull request](https://github.com/FrameworkComputer/EmbeddedController/pull/5) to Framework that adds that same support to their build of `ectool`
> 
> This sounds to me like the repo used in this package is discontinued and all the forked changes were merged upstream, but I'm not 100% sure.

https://github.com/DHowett/FrameworkHacksPkg/releases
There this now, which supports AMD frameworks too.
