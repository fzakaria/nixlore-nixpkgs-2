From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Sat, 24 Apr 2021 12:46:02 +0000
Message-ID: <119628.c826087698@nixpkgs.nixlore.dev>
In-Reply-To: <119628@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#issuecomment-826087698
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was a bad idea to do so many packages at once. It makes mentoring very hard, given there are so many things to critique for first time contributors.

> Let me cherry-pick the commits and do the tasks needed for Home Assistant.

Indeed, let's pick them into their own branches and add the home-assistant integration one by one.
