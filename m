From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:15:25 +0000
Message-ID: <112640.c776636555@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776636555
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking out the previous system generation and starting `phpfpm-nextcloud` from there worked to fix this for now.
It seems, though, that this is still 20.0.7 ... so I'm not sure what's happing here.

Edit: Ah, it seems to be 20.0.7 vs 20.0.7.1!
