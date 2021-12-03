From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix tests on Darwin
Date: Fri, 03 Dec 2021 19:01:49 +0000
Message-ID: <145276.c985757074@nixpkgs.nixlore.dev>
In-Reply-To: <145276@nixpkgs.nixlore.dev>
References: <145276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145276#issuecomment-985757074
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python3Minimal fails on staging so it is quite hard to validate if this change works or not.

Yes I just found that as well locally when testing unrelated things. Seems like a patch fails to apply.
