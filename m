From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timewarrior: 1.3.0 -> 1.4.2
Date: Wed, 02 Sep 2020 18:18:32 +0000
Message-ID: <96962.r481150101@nixpkgs.nixlore.dev>
In-Reply-To: <96962@nixpkgs.nixlore.dev>
References: <96962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96962#pullrequestreview-481150101
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using nix-review
* create timer 
* stop timer
* sum
* lengthen/shorten
* backwards compatibility ( timew 1.2.0 is capable of using the database created by timew 1.4.2)

Reviewed-by: mrVanDalo <mrVanDalo@users.noreply.github.com>
