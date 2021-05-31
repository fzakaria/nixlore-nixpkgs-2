From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 88.0.1 -> 89.0
Date: Mon, 31 May 2021 13:51:57 +0000
Message-ID: <125069.c851506153@nixpkgs.nixlore.dev>
In-Reply-To: <125069@nixpkgs.nixlore.dev>
References: <125069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125069#issuecomment-851506153
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 This will not cleanly backport to 20.09, as we're using rust-cbindgen_latest there.
