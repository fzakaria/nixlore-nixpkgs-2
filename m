From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Tue, 16 Nov 2021 21:39:28 +0000
Message-ID: <146295.c970702139@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-970702139
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I recently started working on `retroarch` and was splitting each of the cores out into their own file. Each core can have any number of customizations and I think it makes sense to treat them separately.

I'll post some of my initial work soon for discussion if that sounds good to you.
