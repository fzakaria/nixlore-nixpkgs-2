From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sat, 18 Mar 2023 14:32:55 +0000
Message-ID: <221183.r1347007286@nixpkgs.nixlore.dev>
In-Reply-To: <221183@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#pullrequestreview-1347007286
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgit2-sys needs to link with the `Security` framework on darwin platforms
