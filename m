From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] diffutils: 3.9 -> 3.10
Date: Tue, 13 Jun 2023 12:29:15 +0000
Message-ID: <233306.c1589209594@nixpkgs.nixlore.dev>
In-Reply-To: <233306@nixpkgs.nixlore.dev>
References: <233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233306#issuecomment-1589209594
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if someone's reached out to upstream (gnulib) about this? (so that we could at least hope for improvement in further future)

Not as far as I’m aware. I don’t see anything on the bug-gnulib mailing list. There doesn’t appear to be an official issue tracker. I’d say I’m surprised this didn’t affect the coreutils update, but it appears its tests are disabled on Darwin.
