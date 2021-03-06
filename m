From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 06 Mar 2021 11:19:13 +0000
Message-ID: <113940.r605748195@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#pullrequestreview-605748195
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've scanned through the diff and with only a very superficial understanding I've found three issues.
It seems like this is a thorny service to package correctly, as evidenced by the size of the diff.
I don't have time to dive into the details; this seems to be something for the co-maintainer to do. Perhaps you can get a review from them?
