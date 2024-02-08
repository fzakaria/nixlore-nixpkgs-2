From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Thu, 08 Feb 2024 20:28:34 +0000
Message-ID: <259629.c1934884810@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#issuecomment-1934884810
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand the purpose of insisting on dragging a version number around if it bears no significance anymore.

I understand that scheme when a specific unreleased "hot fix" commit was chosen and the project intends to cut another release in the future.
In that case, it is quite sane and useful.

But if the version is years behind and the project has no plans to release a new version, that number is meaningless.
When I see stuff like `0-unstable` I get infuriated.

Besides, this is a *should*, not a *must*. Why *must* this be enforced here?

---

Regardless of what I think on this issue, after more than 4 months of keeping this up to date and addressing feedback - including the change from `nightly-YYYY-MM-DD` to `unstable-YYYY-MM-DD` (against explicit upstreams wishes) - my willingness to put further effort into this is quite low.

I will update this PR one last time.
