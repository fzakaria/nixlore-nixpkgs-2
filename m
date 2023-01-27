From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.1 -> 1.67.0
Date: Fri, 27 Jan 2023 15:28:38 +0000
Message-ID: <212811.c1406658106@nixpkgs.nixlore.dev>
In-Reply-To: <212811@nixpkgs.nixlore.dev>
References: <212811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212811#issuecomment-1406658106
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't see why we shouldn't just put them both in this PR
> 
> Did you mean including the llvm update in this PR, or switching to llvm 15 in this PR once it has been added. I am thinking that we do the latter instead

Sorry, was under the impression that we landed the bump already. What I meant was the latter, yup.

I think we should mark this as draft until the bump has landed in staging, which should be very soon judging by the recent discussions over there (#194634).
