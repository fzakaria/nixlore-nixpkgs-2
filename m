From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8 fails to build on linux-x86_64
Date: Sat, 19 Sep 2020 20:21:03 +0000
Message-ID: <98256.c695352321@nixpkgs.nixlore.dev>
In-Reply-To: <98256@nixpkgs.nixlore.dev>
References: <98256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98256#issuecomment-695352321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try using jdk 14? jdk 8 is unmaintained . See also https://github.com/NixOS/nixpkgs/pull/89731 .
