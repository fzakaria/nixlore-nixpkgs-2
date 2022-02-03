From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SEEK_HOLE in coreutils 9.0
Date: Thu, 03 Feb 2022 19:06:53 +0000
Message-ID: <143208.c1029308939@nixpkgs.nixlore.dev>
In-Reply-To: <143208@nixpkgs.nixlore.dev>
References: <143208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143208#issuecomment-1029308939
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we can drop the patch for the next coreutils release, the coreutils maintainers deem this as fixed: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51433#58
