From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolt: 0.22.13 -> 0.23.9
Date: Sun, 07 Mar 2021 06:44:20 +0000
Message-ID: <115088.r605814555@nixpkgs.nixlore.dev>
In-Reply-To: <115088@nixpkgs.nixlore.dev>
References: <115088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115088#pullrequestreview-605814555
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I got an error on Darwin: `getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory`. This is not related to this PR: https://github.com/NixOS/nixpkgs/pulls?q=%22usr%2Flib%2FlibSystem.B.dylib%22.

It works fine on Linux.

Reviewed-by: taku0 <taku0@users.noreply.github.com>
