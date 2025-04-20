From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ath11k wireless subsystem times out
Date: Sun, 20 Apr 2025 09:57:02 +0000
Message-ID: <123025.c2817094125@nixpkgs.nixlore.dev>
In-Reply-To: <123025@nixpkgs.nixlore.dev>
References: <123025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123025#issuecomment-2817094125
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue on ThinkpadT16 Gen2 after waking up from hibernation.

It works normally after restart.

I can find a bunch of

```
wmi command 16387 timeout
failed to send WMI_PDEV_SET_PARAM CMD
```
