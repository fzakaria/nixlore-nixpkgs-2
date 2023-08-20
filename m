From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 22:01:15 +0000
Message-ID: <241474.c1685407383@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#issuecomment-1685407383
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really make sense of the coredump. There lots of libraries that are missing a build-id and lots of stacktraces. It crashes due to a segmentation fault.
