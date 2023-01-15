From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: disable PrivateDevices setting
Date: Sun, 15 Jan 2023 18:16:03 +0000
Message-ID: <210959.c1383216896@nixpkgs.nixlore.dev>
In-Reply-To: <210959@nixpkgs.nixlore.dev>
References: <210959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210959#issuecomment-1383216896
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thoughts about including [the nixos test I wrote](https://github.com/NixOS/nixpkgs/commit/a072d055e58587b6aba777545e62799071ba5287) to catch any future regressions in this area?
> 
> I am unable to add this commit. Can you make a separate PR?
> 
> ```
> git cherry-pick a072d055e58587b6aba777545e62799071ba5287
> fatal: bad object a072d055e58587b6aba777545e62799071ba5287
> ```

Sure, here's a [PR for your PR](https://github.com/Izorkin/nixpkgs/pull/1).
