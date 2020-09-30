From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottom: init at 0.4.7
Date: Wed, 30 Sep 2020 05:07:42 +0000
Message-ID: <99126.r499083984@nixpkgs.nixlore.dev>
In-Reply-To: <99126@nixpkgs.nixlore.dev>
References: <99126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99126#pullrequestreview-499083984
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Works great for me on non-NixOS linux.

Needs IOKit to compile on macOS, and the resulting executable just shows empty graphs. Is that a bug, or is this linux-only?
