From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 17:02:05 +0000
Message-ID: <98769.c699042802@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699042802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we need to add $dev/share to XDG_DATA_DIRS before installation?

That didn't, though I haven't tried the `install: true` patch from before.

I've had enough Nixpkgs work for today, so I'll continue tomorrow, hopefully. Most of the updates are committed in https://github.com/doronbehar/nixpkgs/tree/pkg/gst_all_1/dirty
