From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: missing python3 dependency for smbinfo
Date: Wed, 20 Jan 2021 17:41:15 +0000
Message-ID: <110107.c763817161@nixpkgs.nixlore.dev>
In-Reply-To: <110107@nixpkgs.nixlore.dev>
References: <110107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110107#issuecomment-763817161
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add a check to catch such regressions in the future?

I have added some basic tests to at least avoid this sort of issues in the future.
