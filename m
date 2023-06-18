From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Sun, 18 Jun 2023 00:11:19 +0000
Message-ID: <235951.c1595899816@nixpkgs.nixlore.dev>
In-Reply-To: <235951@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#issuecomment-1595899816
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt thanks for all your helpful comments!
I've switched the title of this PR to just add argilla.
unstructured requires quite a bit more packages (paddleOCR, detectron2.. which are not trivial to package). So I'm going to just make this PR about argilla then will make other PRs with the additional packages.
