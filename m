From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidd: 1.19.0 -> 1.19.1
Date: Sun, 21 Aug 2022 19:14:04 +0000
Message-ID: <185225.c1221604614@nixpkgs.nixlore.dev>
In-Reply-To: <185225@nixpkgs.nixlore.dev>
References: <185225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185225#issuecomment-1221604614
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaofengli You could consider moving the web stuff into $out/ directly as other web apps like Nextloud or Dokuwiki are doing. You don't need subdirectories in this case.
