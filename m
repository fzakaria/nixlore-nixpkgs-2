From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: compatibility with bitstring 4
Date: Mon, 28 Nov 2022 05:34:19 +0000
Message-ID: <203403.r1195227868@nixpkgs.nixlore.dev>
In-Reply-To: <203403@nixpkgs.nixlore.dev>
References: <203403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203403#pullrequestreview-1195227868
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The point is that we want to test the installed executable, not some Python script in the source tree.
Please keep the existing patch and split your commit in two.
