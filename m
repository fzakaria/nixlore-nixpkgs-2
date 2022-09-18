From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Sun, 18 Sep 2022 21:55:21 +0000
Message-ID: <191826.r1111590542@nixpkgs.nixlore.dev>
In-Reply-To: <191826@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#pullrequestreview-1111590542
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There seem to be two non-trivial issues here:

- You're not in the maintainers file
- This packages is not defined in top-level, so it probably can't be installed.

Otherwise, I just had some nit-picky things I noticed, tbh it's probably a quick fix.

I haven't tested it but ig aside from the suggestions it lgtm :)
