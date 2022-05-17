From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.mauiPackages: init at 2.1.2
Date: Tue, 17 May 2022 15:23:12 +0000
Message-ID: <173337.c1129006936@nixpkgs.nixlore.dev>
In-Reply-To: <173337@nixpkgs.nixlore.dev>
References: <173337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173337#issuecomment-1129006936
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you would like, you could also add the missing app pix (including its required lib mauikit-imagetools) which is now working at version 2.1.2 for me.

This would fix my non-working PR here https://github.com/NixOS/nixpkgs/pull/154750

The last missing maui app "station" still crashes for me at version 2.1.2 so we should leave it for now
