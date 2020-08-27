From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeModulesClosure: fixup firmware extraction
Date: Thu, 27 Aug 2020 10:55:25 +0000
Message-ID: <96008.c681875799@nixpkgs.nixlore.dev>
In-Reply-To: <96008@nixpkgs.nixlore.dev>
References: <96008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96008#issuecomment-681875799
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the patch for `kmod` is a mass rebuild and did not make it into the last staging round before branch-off for 20.09, something like this should probably go into master (before branch-off).
