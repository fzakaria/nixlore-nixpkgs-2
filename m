From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 12:37:48 +0000
Message-ID: <108262.c753610779@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753610779
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try any of these versions (the same `nixpkgs` commits referenced in your original post) on my machine they work just fine. I don't think this is a `nixpkgs` issue, at least not related to `php` or `nextcloud`. Rather, it looks like something is off with either the installation or your machine, since it's crashing the same way, but with a different build and in a different place.
