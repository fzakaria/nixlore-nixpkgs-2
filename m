From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailctl: 0.10.0 -> unstable-2022-03-24
Date: Sun, 27 Mar 2022 16:07:24 +0000
Message-ID: <165955.c1079961522@nixpkgs.nixlore.dev>
In-Reply-To: <165955@nixpkgs.nixlore.dev>
References: <165955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165955#issuecomment-1079961522
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd have been nice if you could have waited more then 32 minutes from the time evaluation finished, to the time you merged. Not to mention the fact that there is no explanation either in the commit message or the PR message for why nixpkgs needs the unstable version. Reverting: https://github.com/NixOS/nixpkgs/pull/165965 .
