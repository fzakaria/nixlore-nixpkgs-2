From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: delete
Date: Sun, 18 Oct 2020 16:00:05 +0000
Message-ID: <100770.c711253049@nixpkgs.nixlore.dev>
In-Reply-To: <100770@nixpkgs.nixlore.dev>
References: <100770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100770#issuecomment-711253049
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you can update it, why not (my main point is: do you think you have time to keep it up to date in the future ?).
But since a few versions, ns-3 uses waf and python3 specific features in its wscript files, so, I guess you'll have to work around https://github.com/NixOS/nixpkgs/issues/69305 … Good luck for DCE, I really hope you'll be able to get where you want to ! (and I totally get the comment about the academic side).

In anyway, thanks,
