From: "joshuaclayton" <joshuaclayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Fri, 18 Dec 2020 02:33:57 +0000
Message-ID: <107077.c747828625@nixpkgs.nixlore.dev>
In-Reply-To: <107077@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#issuecomment-747828625
X-GitHub-Login: joshuaclayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lrworth ah, neat! I just pushed [a new commit in as of yesterday](https://github.com/unused-code/unused/commit/507ac5bf748f10ea25127031eb31e5fe58683004) to better support non-UTF-8 tags files (this was an issue in the Haskell version as well: https://github.com/joshuaclayton/unused/issues/72).

I'm going to cut a 0.2 release in the next few minutes (in case it's not too much trouble to include that rather than 0.1) since I'm guessing it may be a sticking point for folks.
