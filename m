From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 04 Jul 2023 19:36:24 +0000
Message-ID: <234651.r1513322137@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#pullrequestreview-1513322137
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the general functions themselves, and how they're used for python need to be tested.

I'm pretty sure that neither part of the code is final, so we can't afford to dig ourselves into a hole here.

(Did I write the general `extend*` functions or only give a suggestion? I don't recall. My apologies if I should have provided tests.)
