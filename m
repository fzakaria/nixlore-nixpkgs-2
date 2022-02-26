From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsftpd: enable seccomp
Date: Sat, 26 Feb 2022 08:12:19 +0000
Message-ID: <158974.c1051805478@nixpkgs.nixlore.dev>
In-Reply-To: <158974@nixpkgs.nixlore.dev>
References: <158974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158974#issuecomment-1051805478
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting the server, uploading and downloading a file?

Yeah, something like that. Just something basic. 

> Do you maybe have an example config that I could re-use for that?

I suggest taking a look at some of the existing tests. It's a good way to get a feel for how to write these things.
