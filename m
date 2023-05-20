From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: fix package conflict and HOME errors when loading modules
Date: Sat, 20 May 2023 06:13:06 +0000
Message-ID: <232913.c1555670750@nixpkgs.nixlore.dev>
In-Reply-To: <232913@nixpkgs.nixlore.dev>
References: <232913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232913#issuecomment-1555670750
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the debugging effort!

Maybe add a passthru attribute like `unwrapped`, too, to have access to StumpWM-as-library if desired?

Sorry for misclicking…
