From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Importing emojis into Mastodon using tootctl not working due missing dependency
Date: Tue, 15 Nov 2022 12:09:55 +0000
Message-ID: <201294.c1315223453@nixpkgs.nixlore.dev>
In-Reply-To: <201294@nixpkgs.nixlore.dev>
References: <201294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201294#issuecomment-1315223453
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think imagemagick should just be added to the PATH of `mastodon_env` here?
