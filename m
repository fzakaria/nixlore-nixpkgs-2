From: "blkgoose" <blkgoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Mon, 09 Oct 2023 13:45:09 +0000
Message-ID: <239390.c1753045550@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1753045550
X-GitHub-Login: blkgoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having issues after trying to login with google SSO, I can see the log trying to use the access token, and after a couple of seconds it just SIGSEGV.

I even tried using the username and password system, it logs me in, and after a couple of seconds it SIGSEGV again, and it continue doing so after every restart.

Edit: I just noticed that this problem is common in every Linux build, so this build doesn't seem to be the cause.
