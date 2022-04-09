From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 12:03:50 +0000
Message-ID: <167971.c1093962314@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093962314
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah. We shouldn't disable these tests. They detected a regression in curl and this is why we have them, isn't it?
