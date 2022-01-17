From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manpages: empty $out/bin
Date: Mon, 17 Jan 2022 20:23:48 +0000
Message-ID: <154761.c1014863972@nixpkgs.nixlore.dev>
In-Reply-To: <154761@nixpkgs.nixlore.dev>
References: <154761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154761#issuecomment-1014863972
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this package is only meant to package some common man docs, not the man utility itself, and the /bin directory is just to get it added to PATH
