From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zd1211: only copy firmware files according to readme, update license
Date: Mon, 15 Jan 2024 10:54:02 +0000
Message-ID: <259168.r1821445484@nixpkgs.nixlore.dev>
In-Reply-To: <259168@nixpkgs.nixlore.dev>
References: <259168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259168#pullrequestreview-1821445484
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

README text for reference:

```
This distribution contains the firmware files for the
ZD1211 chip, which is used in WLAN USB sticks. Copy the zd1211_* files to
/lib/firmware/zd1211, where they can be loaded by the rewritten
zd1211 driver.
```

Reviewed-by: raboof <raboof@users.noreply.github.com>
