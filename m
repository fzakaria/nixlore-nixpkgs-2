From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goffice: 0.10.47 -> 0.10.48
Date: Tue, 01 Sep 2020 22:27:53 +0000
Message-ID: <96332.c685167111@nixpkgs.nixlore.dev>
In-Reply-To: <96332@nixpkgs.nixlore.dev>
References: <96332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96332#issuecomment-685167111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that seems to be the case, would not expect it to break if they do not match, though.

I just recently started tagging PRs with `8.has: upstream changes reviewed` after reviewing the changelogs so that I can immediately notice when this was not done in previous updates. So after you pushed here (good catch) I had to review gnumeric too or the tag would not be true.
