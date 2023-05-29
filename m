From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.36 installCheck uses LD_PRELOAD
Date: Mon, 29 May 2023 12:05:36 +0000
Message-ID: <176999.c1567053195@nixpkgs.nixlore.dev>
In-Reply-To: <176999@nixpkgs.nixlore.dev>
References: <176999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176999#issuecomment-1567053195
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized I didn't encounter this in the latest build of git from nixpkgs. I'm looking at the updated test-lib.sh, but I don't see anything that would change the behavior. but closing would be fine with me, thanks.
