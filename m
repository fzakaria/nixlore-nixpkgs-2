From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: Add merge chance badge
Date: Mon, 18 Jan 2021 21:10:42 +0000
Message-ID: <109801.c762471876@nixpkgs.nixlore.dev>
In-Reply-To: <109801@nixpkgs.nixlore.dev>
References: <109801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109801#issuecomment-762471876
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 74 there is an issue open https://github.com/PiotrZakrzewski/merge-chance/issues/4 that might increase it to 100-200 once resolved. I don't think that would change the statistics though.

As far as PRs being open and unmerged, I agree it's a problem - there was a [Discourse thread](https://discourse.nixos.org/t/suggestion-to-help-maintainers-with-nixpkgs-prs-bloat/4794/6) from 2019, and of course the "PRs ready for review" threads see a lot of activity. I haven't looked at it much but the site code is open source, it's probably easy to modify to get different statistics. The outsider detection definitely isn't working right since jonringer is included as a "outsider" contributor but he's actually on the release team.
