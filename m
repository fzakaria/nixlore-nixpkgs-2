From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Sun, 14 Mar 2021 12:34:20 +0000
Message-ID: <102242.c798899438@nixpkgs.nixlore.dev>
In-Reply-To: <102242@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#issuecomment-798899438
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible and agreeable I would put all of the greeters (gtkgreet, wlgreet, etc..) under the `greetd.` prefix so it the greeters would just be `greetd.gtkgreet` or `greetd.wlgreet`, as imo it makes it cleaner in the long run
