From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: Add Wayland support; format drv
Date: Thu, 06 Apr 2023 11:04:22 +0000
Message-ID: <221180.r1374636079@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180#pullrequestreview-1374636079
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for the formatting

But I don't see wayland working?

I'm running it on Sway like this:

```
SDL_VIDEODRIVER=wayland ./result/bin/factorio
```

I'm testing it with xeyes, the eyes are still moving when I move the cursor into the factorio window. Am I missing something?
