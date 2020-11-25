From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xlife: init at 6.7.5
Date: Wed, 25 Nov 2020 01:39:31 +0000
Message-ID: <103884.c733407565@nixpkgs.nixlore.dev>
In-Reply-To: <103884@nixpkgs.nixlore.dev>
References: <103884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103884#issuecomment-733407565
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I couldn't reproduce this build error.

I wonder if there is an issue in the Imakefile: https://sourceforge.net/p/xlife-cal/xlife/HEAD/tree/trunk/Imakefile

The closest I could find to that error was this Red Hat Bugzilla thread: https://bugzilla.redhat.com/show_bug.cgi?id=1605031
