From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Wed, 27 Sep 2023 19:00:29 +0000
Message-ID: <245923.r1647364925@nixpkgs.nixlore.dev>
In-Reply-To: <245923@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#pullrequestreview-1647364925
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Besides from this one small mistake everything looks good to go. The indentation in the generated config file is all wrong, however this is irrelevant for bacula to work and was already the case before your PR. Since I also don't know an easy fix for that, I would suggest to just ignore it for now.
