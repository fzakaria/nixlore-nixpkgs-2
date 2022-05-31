From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 06:38:26 +0000
Message-ID: <174156.r989906772@nixpkgs.nixlore.dev>
In-Reply-To: <174156@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#pullrequestreview-989906772
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Aside from the comments on the code by @ckiee, I think the code looks good.

However you should look into the contributing guidelines for commit messages: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

Then you should look into rebasing to reword the commit messages to follow the contribution guidelines.

I was also a bit surprised that this wasn't packaged, because I packaged `sunwait` with the purpose to further on to package this. However I ran into hardware problems with certain shades of colors with my monitor so I couldn't really make use of `sunpaper` due to this... So I guess I never got around to packaging it. :sweat_smile:
