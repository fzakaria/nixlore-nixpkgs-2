From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Fri, 28 Apr 2023 11:53:24 +0000
Message-ID: <227690.c1527453390@nixpkgs.nixlore.dev>
In-Reply-To: <227690@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#issuecomment-1527453390
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it with https://github.com/NixOS/nixpkgs/pull/227288/commits/f7e7809ad57126f8f33a2d289b01fedf662ccbf4 but this feels a bit fishy. It’s unclear to me whether all those overrides are needed on all plattforms.
