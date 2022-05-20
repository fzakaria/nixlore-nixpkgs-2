From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Fri, 20 May 2022 18:00:22 +0000
Message-ID: <170641.c1133173507@nixpkgs.nixlore.dev>
In-Reply-To: <170641@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#issuecomment-1133173507
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! Though I now see that tests are failing on x86_64-darwin. Could you take a look at that? According to the website, it should run on MacOS as well. Perhaps you can take a hint from [this older PR](https://github.com/NixOS/nixpkgs/pull/155639)?
