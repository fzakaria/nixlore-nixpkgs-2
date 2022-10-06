From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 10:31:26 +0000
Message-ID: <191922.c1269772403@nixpkgs.nixlore.dev>
In-Reply-To: <191922@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#issuecomment-1269772403
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I refactored the `settings` option according to RFC42. This should help ease the effort needed to update the module if the upstream author decides to change some of the config parameters. Thanks for the recommendation! 

Along with this, I made the changes you suggested. Please review.
