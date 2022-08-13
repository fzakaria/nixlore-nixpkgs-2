From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Sat, 13 Aug 2022 12:29:28 +0000
Message-ID: <155058.c1214149132@nixpkgs.nixlore.dev>
In-Reply-To: <155058@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#issuecomment-1214149132
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build with nixos-unstable anymore. I tried to update it to 1.12.1 but there were some changes in cmake so it couldn't find nsync.
