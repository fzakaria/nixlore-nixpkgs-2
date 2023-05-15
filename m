From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Mon, 15 May 2023 21:28:56 +0000
Message-ID: <229551.r1427394315@nixpkgs.nixlore.dev>
In-Reply-To: <229551@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#pullrequestreview-1427394315
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, only thing remaining is launching steam games from the app. For general use I do launch via steam itself, not r2modman, but it would be helpful for user-friendliness. I can't think of a better way than maybe adding an option to derivation to use steam-run, even though that still feels awkward.

Reviewed-by: huantianad <huantianad@users.noreply.github.com>
