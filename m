From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Thu, 08 Jul 2021 06:57:09 +0000
Message-ID: <129535.r701701279@nixpkgs.nixlore.dev>
In-Reply-To: <129535@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#pullrequestreview-701701279
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `maintainer-list` is still more or less alphabetically sorted. I guess that you would find multiple displacements but we should try our best.

`all-packages.nix` is indeed a different story. I would put the entry somewhere around line 7142 to have it in the "Application"'s block.
