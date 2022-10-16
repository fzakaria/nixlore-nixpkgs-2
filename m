From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Sun, 16 Oct 2022 16:47:24 +0000
Message-ID: <195744.c1280006839@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1280006839
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda or @rnhmjoj any comment on here? I don't really see a downside to this, and it should make the package easier to maintain going forward. I understand the qt6 version makes things kinda messy, but ideally the qt6 work will soon be a part of an official release and we can remove the extra logic soon, and then we'll have a much simpler package to deal with.
