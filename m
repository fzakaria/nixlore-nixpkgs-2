From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cwl-utils: 0.26 -> 0.28; fix build
Date: Sun, 13 Aug 2023 05:01:29 +0000
Message-ID: <248807.c1676228140@nixpkgs.nixlore.dev>
In-Reply-To: <248807@nixpkgs.nixlore.dev>
References: <248807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248807#issuecomment-1676228140
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My failures are due to running with sandbox enabled on macOS (without a sandbox profile, the tests don't have access to the CPU count).
