From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: use latest JDK
Date: Sat, 26 Nov 2022 10:34:47 +0000
Message-ID: <202963.c1328021822@nixpkgs.nixlore.dev>
In-Reply-To: <202963@nixpkgs.nixlore.dev>
References: <202963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202963#issuecomment-1328021822
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An exception is printed when running under aarch64-darwin: https://bugs.openjdk.org/browse/JDK-8283347, but the app works fine.
