From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhs: init at 0.1.1
Date: Fri, 28 Oct 2022 14:34:45 +0000
Message-ID: <198112.c1295077689@nixpkgs.nixlore.dev>
In-Reply-To: <198112@nixpkgs.nixlore.dev>
References: <198112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198112#issuecomment-1295077689
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any clue what's up with the dependencies, btw? We're using Go 1.19, so not sure why `go mod vendor` is saying we aren't...

Looks like it succeeded on your machine, since you got the vendor hash? Huh...
