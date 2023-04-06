From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-files: 6.3.0 -> 6.3.1
Date: Thu, 06 Apr 2023 15:21:04 +0000
Message-ID: <224918.c1499243927@nixpkgs.nixlore.dev>
In-Reply-To: <224918@nixpkgs.nixlore.dev>
References: <224918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224918#issuecomment-1499243927
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test has been queued for a day :upside_down_face: I will try to re-trigger them `@ofborg test pantheon` tomorrow, or you might do that [as soon as](https://github.com/NixOS/nixpkgs/pull/224918#issuecomment-1498370701) you found the webkitgtk builds done on hydra (i.e. nothing queued in [here](https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk.aarch64-linux), [here](https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk.x86_64-linux), [here](https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk_4_1.x86_64-linux) and [here](https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk_4_1.aarch64-linux)). Though I don't expect the test to fail as long as nixpkgs-review is happy.
