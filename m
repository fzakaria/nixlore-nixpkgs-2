From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systray-x: init at 0.9.2
Date: Thu, 06 Apr 2023 02:34:47 +0000
Message-ID: <224691.c1498408442@nixpkgs.nixlore.dev>
In-Reply-To: <224691@nixpkgs.nixlore.dev>
References: <224691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224691#issuecomment-1498408442
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems support was added to firefox in https://github.com/NixOS/nixpkgs/pull/31572 and latest modified in https://github.com/NixOS/nixpkgs/commit/ec8a9cddc814ea3ee60ae3984ccd17d70bf26d0a

I can try to replicate this for thunderbird, a very similar patch should work. Can I do this in this PR or should it be a seperate PR?

PS: Also see the related options https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.nativeMessagingHosts
