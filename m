From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: add option to install a youtube-dl alias
Date: Mon, 20 Sep 2021 11:54:16 +0000
Message-ID: <138626.c922858914@nixpkgs.nixlore.dev>
In-Reply-To: <138626@nixpkgs.nixlore.dev>
References: <138626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138626#issuecomment-922858914
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last commit is from 2021-07-01. If this goes on, how would we inform users of the inactivity? Would we switch youtube-dl to yt-dlp silently? Would we have `meta.deprecated = true;` and `permittedDeprecatedPackages`?
