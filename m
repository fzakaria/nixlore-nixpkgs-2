From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: add patch to restrict embedded-{ps,svg} when -dsafe is used
Date: Sat, 03 Oct 2020 01:55:17 +0000
Message-ID: <99220.c703027779@nixpkgs.nixlore.dev>
In-Reply-To: <99220@nixpkgs.nixlore.dev>
References: <99220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99220#issuecomment-703027779
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Works as expected on a few projects locally, but I don't do any PS or SVG embedding. Given that the patch is so simple, and upstream is satisfied, though, I'd say this should be merged.
