From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Fri, 18 Nov 2022 17:21:37 +0000
Message-ID: <197986.c1320311655@nixpkgs.nixlore.dev>
In-Reply-To: <197986@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#issuecomment-1320311655
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt I described the whole situation about why glibc-nscd is problematic over in https://flokli.de/posts/2022-11-18-nsncd/. Let me know what you think of this should still end up in the release notes.

The main intent for the release notes is making people aware of the option to test it, so we can switch the default eventually.
