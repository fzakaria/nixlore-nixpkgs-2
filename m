From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Sat, 05 Nov 2022 07:36:46 +0000
Message-ID: <199618.c1304432522@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1304432522
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hah! Thanks for the info, I've dropped the 252 patch again (it's still accessible in https://github.com/martinetd/nixpkgs/commits/systemd_252 for later/if required)

Regarding build time, it's just my computer, I don't think this is too bad. I ran some nixosTests.systemd* with 251.7 and didn't run in any troubles, but let's let ofborg check again.
