From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Fri, 03 Jun 2022 18:57:54 +0000
Message-ID: <173452.c1146270812@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1146270812
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlumpMath as far as I can see this PR hasn't been properly squashed, to match the desired commit convention you'll need something like this:

https://user-images.githubusercontent.com/894884/171930411-ed621d6f-a848-4461-844f-5e1816b0ddf8.png

here's a working branch: https://github.com/NixOS/nixpkgs/compare/master...kubukoz:nbb?expand=1 - we can try to force push to your branch to get these commits, or I can reopen the PR for you.
