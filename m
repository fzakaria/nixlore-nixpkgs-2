From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: fixes to make one test work again
Date: Mon, 27 Sep 2021 22:28:01 +0000
Message-ID: <139638.c928368204@nixpkgs.nixlore.dev>
In-Reply-To: <139638@nixpkgs.nixlore.dev>
References: <139638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139638#issuecomment-928368204
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it was just the flaky `nixosTests.bittorrent` and not `nixosTests.transmission`.  (Currently both are in `transmission.tests`.)
