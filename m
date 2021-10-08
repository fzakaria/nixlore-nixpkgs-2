From: "omidmnz" <omidmnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-with-fonts: fix lilypond not finding its libraries
Date: Fri, 08 Oct 2021 21:36:36 +0000
Message-ID: <140490.c939129278@nixpkgs.nixlore.dev>
In-Reply-To: <140490@nixpkgs.nixlore.dev>
References: <140490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140490#issuecomment-939129278
X-GitHub-Login: omidmnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for calling this out! I've made some inline comments and suggestions. By the way, we should probably migrate from https://github.com/OpenLilyPondFonts/ to https://github.com/openlilylib/notation-fonts at some point.

I fixed the PR with your suggestions, I agree with you that `wrapProgram` is preferred.
