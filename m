From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow: 1.15.2 Fix
Date: Tue, 25 Aug 2020 13:27:39 +0000
Message-ID: <96273.r474479510@nixpkgs.nixlore.dev>
In-Reply-To: <96273@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273#pullrequestreview-474479510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Having another version of numpy is not an option. 

In my opinion this expression needs to be removed. If you or anyone else needs older versions around, then you need to maintain them yourselves elsewhere.
