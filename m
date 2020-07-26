From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ihatemoney: fix CVE-2020-15120
Date: Sun, 26 Jul 2020 20:51:22 +0000
Message-ID: <93939.c664038736@nixpkgs.nixlore.dev>
In-Reply-To: <93939@nixpkgs.nixlore.dev>
References: <93939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93939#issuecomment-664038736
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No we are already at 4.2 and it's not possible to downgrade (due to sqlite not being able to drop columns). The next release is 5.0 but is not ready yet.
