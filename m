From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] qutebrowser does not start
Date: Sun, 27 Sep 2020 08:51:23 +0000
Message-ID: <98885.c699606478@nixpkgs.nixlore.dev>
In-Reply-To: <98885@nixpkgs.nixlore.dev>
References: <98885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98885#issuecomment-699606478
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating qutebrowser to use 5.15 should work too but there are a number [issue](https://github.com/qutebrowser/qutebrowser/search?q=5.15&type=issues) still,
so I would continue to use 5.14. Backporting that commit seems the best solution, there's a PR already: https://github.com/NixOS/nixpkgs/pull/98854
