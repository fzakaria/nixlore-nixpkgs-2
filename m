From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for static capnproto libs
Date: Tue, 03 Nov 2020 15:17:48 +0000
Message-ID: <102084.c721192420@nixpkgs.nixlore.dev>
In-Reply-To: <102084@nixpkgs.nixlore.dev>
References: <102084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102084#issuecomment-721192420
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah libtool is weird with static libs

I think pkgsStatic came later and is trying to force the use of musl libc to ease the process, but I am not sure how it really works
