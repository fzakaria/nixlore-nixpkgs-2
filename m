From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambee: init at 0.2.1
Date: Sat, 12 Jun 2021 11:54:52 +0000
Message-ID: <126326.c860043161@nixpkgs.nixlore.dev>
In-Reply-To: <126326@nixpkgs.nixlore.dev>
References: <126326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860043161
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frenck, what's the reason you are against it?

It's a Home Assistant dependency and as a dependency it has to be present otherwise users would not be able to use the `ambee` integration.
