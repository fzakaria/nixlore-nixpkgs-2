From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: add OOMScoreAdjust -999
Date: Thu, 11 Aug 2022 07:56:42 +0000
Message-ID: <185880.c1211664141@nixpkgs.nixlore.dev>
In-Reply-To: <185880@nixpkgs.nixlore.dev>
References: <185880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185880#issuecomment-1211664141
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good tip! I've added a commit with `CPUScheduling` and `IOScheduling` tweaks.
