From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.21.2 -> 1.21.3
Date: Thu, 10 Mar 2022 18:44:49 +0000
Message-ID: <163143.c1064378644@nixpkgs.nixlore.dev>
In-Reply-To: <163143@nixpkgs.nixlore.dev>
References: <163143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163143#issuecomment-1064378644
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GNU Wget NEWS -- history of user-visible changes.
> 
> * Noteworthy changes in release 1.21.3 (2022-02-26)
> 
> ** Fix computation of total bytes downloaded during FTP transfers
> 
> ** Add option to select TLS 1.3 on the command line
> 
> ** Fix HSTS build issues on some 64-bit big-endian systems
> 
> ** Hide password during status report in --no-verbose
> 
> ** Remove a spurious print statement that showed up even during --quiet
> 
> ** Some more cleanups and bug-fixes

---

What is the motivation for the backport label @alyssais ?
