From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: cherry-pick patch to fix tests
Date: Fri, 13 Jan 2023 00:31:53 +0000
Message-ID: <210455.c1381153688@nixpkgs.nixlore.dev>
In-Reply-To: <210455@nixpkgs.nixlore.dev>
References: <210455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210455#issuecomment-1381153688
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that failure had nothing to do with this patch vs the previous one, just a newer nixos-rebuild generation with linuxPackages_latest being 6.1.1 rather than 6.0.2.
