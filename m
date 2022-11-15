From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon: Many different segfaults in puma and sidekiq threads
Date: Tue, 15 Nov 2022 17:06:38 +0000
Message-ID: <201326.c1315616287@nixpkgs.nixlore.dev>
In-Reply-To: <201326@nixpkgs.nixlore.dev>
References: <201326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201326#issuecomment-1315616287
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a fix for blurhash that has been pushed recently, might be related, I had the problem on my nixos : https://github.com/mastodon/mastodon/pull/20388
