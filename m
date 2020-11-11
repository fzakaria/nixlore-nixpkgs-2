From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow_2: add TensorFlow 2 as a library
Date: Wed, 11 Nov 2020 09:04:51 +0000
Message-ID: <103292.c725298792@nixpkgs.nixlore.dev>
In-Reply-To: <103292@nixpkgs.nixlore.dev>
References: <103292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103292#issuecomment-725298792
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same way in `bin.nix`. I'd be happy to fix it, but I suggest doing that in a separate commit, and then for both `bin.nix` and `bin_2.nix` in the same way.

@SuperSandro2000 Thanks for looking at this!
