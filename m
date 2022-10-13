From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/stdenv: Move non-stdenv hooks out of stdenv chapter
Date: Thu, 13 Oct 2022 19:00:25 +0000
Message-ID: <195796.rc995014229@nixpkgs.nixlore.dev>
In-Reply-To: <195796.rc995004479@nixpkgs.nixlore.dev>
References: <195796@nixpkgs.nixlore.dev> <195796.rc995004479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195796#discussion_r995014229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1133,164 +1140,6 @@ Similarly, the CC Wrapper follows the Bintools Wrapper in defining standard envi
>  
>  Here are some more packages that provide a setup hook. Since the list of hooks is extensible, this is not an exhaustive list. The mechanism is only to be used as a last resort, so it might cover most uses.

These are the lines that have been removed and added to the chapter referenced by Other hooks.
You might have misinterpreted the diff.
