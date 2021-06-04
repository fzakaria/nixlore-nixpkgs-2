From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: unmaintain & mark as insecure
Date: Fri, 04 Jun 2021 21:41:23 +0000
Message-ID: <125732.c855015000@nixpkgs.nixlore.dev>
In-Reply-To: <125732@nixpkgs.nixlore.dev>
References: <125732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125732#issuecomment-855015000
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some work to update the Electron version (https://github.com/ramboxapp/community-edition/pull/2897), but it's not merged because it breaks Skype (https://github.com/ramboxapp/community-edition/issues/2947). I guess marking the vulnerabilities is the best Nixpkgs can do, unless the Skype issue is fixed or an active fork appears.
