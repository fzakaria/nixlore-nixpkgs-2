From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Wed, 12 Jun 2024 18:07:15 +0000
Message-ID: <258058.c2163629039@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-2163629039
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ideas @jtojnar . I added both a notice to the upcoming release notes, based on [the text you wrote here](https://pad.lassul.us/lHdWr37LRxS-8gEHYWvfuA).

> > They are the defaults for older version and would minimize confusion if someone switches between V3 and V4.
> 
> I think this is not our responsibility. And doing so might instead cause confusion for people switching from other distribution to NixOS. At most, we can mention it in the announcement.

I agree. I'll write a comment at [the discourse thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/) when this is merged.
