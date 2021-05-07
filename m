From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Fri, 07 May 2021 14:47:10 +0000
Message-ID: <122023.c834474327@nixpkgs.nixlore.dev>
In-Reply-To: <122023@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#issuecomment-834474327
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @shlok Thank you for testing the script!

My pleasure :)

> Do you think it would be smart to set that variable in the beginning of the script to prevent this from happening for other users?

I'm not sure about that. For me it was a mere workaround based on an internet search that led me to https://github.com/commercialhaskell/stack/issues/793
