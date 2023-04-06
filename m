From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 21:14:29 +0000
Message-ID: <222266.c1499639020@nixpkgs.nixlore.dev>
In-Reply-To: <222266@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#issuecomment-1499639020
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's odd it worked fine for me on Linux - all my tests passed when I tried to build it.

Same, which spooks me because `pip install` or `pip upgrade` should generally be failing here (and did in fact fail on darwin)
