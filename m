From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update.py script for vim plugins hits github rate limit
Date: Fri, 16 Apr 2021 12:00:26 +0000
Message-ID: <119534.c821125214@nixpkgs.nixlore.dev>
In-Reply-To: <119534@nixpkgs.nixlore.dev>
References: <119534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119534#issuecomment-821125214
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can go through the related issues to get to work around. Basically you need to authenticate with a github token to increase the rate limit or you can decrease the update.py's speed by using --proc=1
