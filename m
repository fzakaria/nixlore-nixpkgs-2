From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 08:01:16 +0000
Message-ID: <176557.r1056892785@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#pullrequestreview-1056892785
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I surely do not want to stall this PR. Yet let me throw in the consideration that having sub-par documentation will perpetuate the situation we currently have with people being confused to the point of not being able to use features like these. The recent changes appear to me to have the same problem as @Ericson2314's cross compilation notes: they are deeply cursed by intimate knowledge of the implementation. I tried to address this with suggestions.

I won't oppose merging, but would like to note that I fear it may be more work for someone else, not involved here, to sit down later and figure out how to simplify this than discussing it while it's still warm.
