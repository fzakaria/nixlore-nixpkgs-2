From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 09:29:09 +0000
Message-ID: <132286.c890484534@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890484534
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the bug was introduced in 4.5, and the fix is not yet part of a release, see the top of the readme:

```
NEWS
----

2021-07-25 Important bug found in release.

A new point release will be forthcomming in the
next couple of days.  Sooner if no other release
bugs are reported.
```
