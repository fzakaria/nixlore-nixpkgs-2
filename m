From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: replace youtube-dl with yt-dlp
Date: Thu, 21 Oct 2021 19:44:23 +0000
Message-ID: <142033.c948948121@nixpkgs.nixlore.dev>
In-Reply-To: <142033@nixpkgs.nixlore.dev>
References: <142033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142033#issuecomment-948948121
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The argument name in mpv's wrapper changed, meaning users doing what this PR does will have their use case broken.
