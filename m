From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Fri, 23 Aug 2024 03:18:27 +0000
Message-ID: <208936.c2306105490@nixpkgs.nixlore.dev>
In-Reply-To: <208936@nixpkgs.nixlore.dev>
References: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936#issuecomment-2306105490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm Steam games are still starting and immediately stopping when programs.gamescope.capSysNice is enabled. Disabling it allows games to load correctly, but as others have mentioned, after about 30 minutes, the performance degrades. This issue needs to be re-opened.
