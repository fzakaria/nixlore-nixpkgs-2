From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.zigpy: 0.33.0 -> 0.34.0, python3Packages.bellows: 0.24.0 -> 0.25.0
Date: Mon, 14 Jun 2021 05:41:04 +0000
Message-ID: <126667.c860380571@nixpkgs.nixlore.dev>
In-Reply-To: <126667@nixpkgs.nixlore.dev>
References: <126667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126667#issuecomment-860380571
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this breaks `test_new_device_join_and_bind_complex` in zigpy-znp. Does it ever completes tests for you? Mine has frozen a few times, and failed once.
