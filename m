From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 00:57:53 +0000
Message-ID: <208964.c1374674490@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374674490
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can keep force pushing to the source repo now, but in the future, please don't -- especially when the update script get added, since it'll require manual fixes to @r-ryantm's PRs.

In general, as you said earlier, it's really not a good habit for things you intend other people to use, and especially if you're packaging it for a wider audience like you're doing here.
