From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: wrap binaries to add libexec to path
Date: Sat, 16 Oct 2021 10:39:31 +0000
Message-ID: <141774.c944895397@nixpkgs.nixlore.dev>
In-Reply-To: <141774@nixpkgs.nixlore.dev>
References: <141774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141774#issuecomment-944895397
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to test this correctly, but the change looks good. Will this add the required utilities like `uptime` and `uname` to the $PATH?
