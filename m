From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Wed, 27 Mar 2024 22:29:09 +0000
Message-ID: <200100.c2024095245@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-2024095245
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the newest tagged versions and add more tests.
Mark broken on fail-to-build Python versions of gfal2-python. gfal2-python 1.12.2 builds on Python <= 3.11, which is better than before.
