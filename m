From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Thu, 21 Sep 2023 21:08:26 +0000
Message-ID: <241992.c1730304937@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1730304937
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I learned that we do have stable URLs. We use todesktop, and according to https://www.todesktop.com/docs/recipes/download-links-from-your-website you can just use:

https://download.beeper.com/versions/3.77.21/linux/appImage/x64

to download the appimage for any version.

For future releases, we should utilize that.
