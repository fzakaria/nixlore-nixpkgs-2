From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix path to dmesg
Date: Sun, 22 Sep 2024 18:00:28 +0000
Message-ID: <258027.c2366896208@nixpkgs.nixlore.dev>
In-Reply-To: <258027@nixpkgs.nixlore.dev>
References: <258027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258027#issuecomment-2366896208
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can always use `lib.versionOlder` in case it gets merged to 6.12.
