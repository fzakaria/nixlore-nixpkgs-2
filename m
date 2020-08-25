From: "goffrie" <goffrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Frequent segmentation faults in libappindicator
Date: Tue, 25 Aug 2020 07:35:40 +0000
Message-ID: <96063.c679858142@nixpkgs.nixlore.dev>
In-Reply-To: <96063@nixpkgs.nixlore.dev>
References: <96063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96063#issuecomment-679858142
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, that worked for me (though I needed [another patch to get things building](https://github.com/goffrie/nixpkgs/commit/68eda259519ba31dadaa23eaa7bdb841c6fd6bb2)).
