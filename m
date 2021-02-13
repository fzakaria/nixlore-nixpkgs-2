From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add criu support
Date: Sat, 13 Feb 2021 22:05:09 +0000
Message-ID: <112769.c778684587@nixpkgs.nixlore.dev>
In-Reply-To: <112769@nixpkgs.nixlore.dev>
References: <112769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112769#issuecomment-778684587
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Indeed `criu` doesn't build on aarch64 (just tested). I'll make a PR making it check against criu supported platforms.
