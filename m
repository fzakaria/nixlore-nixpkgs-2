From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Sat, 01 Apr 2023 08:26:01 +0000
Message-ID: <207308.c1492877260@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#issuecomment-1492877260
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, while trying out `micronaut` from nixpkgs, I discovered this thread as it also crashes with incorrectly set `JAVA_HOME`. I think it might be related, so any blocker for this? I see gradle 8 PR is approved and is just waiting to get merged.
