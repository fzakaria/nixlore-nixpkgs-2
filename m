From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.setuptools-scm: fix cross compile of dependents
Date: Tue, 09 Aug 2022 16:51:13 +0000
Message-ID: <179728.c1209628350@nixpkgs.nixlore.dev>
In-Reply-To: <179728@nixpkgs.nixlore.dev>
References: <179728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179728#issuecomment-1209628350
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to somewhat better detect when we're missing setuptools with https://github.com/NixOS/nixpkgs/pull/185815.
