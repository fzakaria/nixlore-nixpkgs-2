From: "knorrie" <knorrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 09:24:36 +0000
Message-ID: <120638.c826669182@nixpkgs.nixlore.dev>
In-Reply-To: <120638@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#issuecomment-826669182
X-GitHub-Login: knorrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the reminder, @mweinelt.

It seems I also need to fix some text formatting issues. Previously I just included the whole README.md as pypi long description, but that's not a good idea any more since I wrote a lot more stuff in the README. :D 

Also, I'm not a pypi guru, I never use pip myself. So, if someone can give (based on the simple setup.py stuff I have now) some advice on the best way to include the example programs (from bin), so that they're included in the way that's most convenient for you to use, then help is much appreciated.
