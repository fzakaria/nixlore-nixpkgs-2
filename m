From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: add webkitgtk-6.0 support
Date: Mon, 27 Mar 2023 00:30:26 +0000
Message-ID: <223279.c1484294653@nixpkgs.nixlore.dev>
In-Reply-To: <223279@nixpkgs.nixlore.dev>
References: <223279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223279#issuecomment-1484294653
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MR has been merged on upstream, this should be good to go once we fetch the merged patch I guess? (the commit message can be something like `komikku: Add webkitgtk-6.0 support`)

You can ignore the aarch64-linux failures on ofborg (some `tracker` tests are failing I think).

**Edit:** Ah I just saw https://gitlab.com/valos/Komikku/-/merge_requests/208#note_1328547240, is that a blocker?
