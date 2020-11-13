From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_raptor2: add patch for CVE-2017-18926
Date: Fri, 13 Nov 2020 14:08:13 +0000
Message-ID: <103134.c726784190@nixpkgs.nixlore.dev>
In-Reply-To: <103134@nixpkgs.nixlore.dev>
References: <103134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103134#issuecomment-726784190
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports:
`20.09`: a62679c2476d0cb2cd7ec5f2b20caea12f53437c
`20.03`: 51105e33db6efa6dbe3dd7b25ecfa02aefe391f5

I also [asked the author](https://github.com/dajobe/raptor/commit/590681e546cd9aa18d57dc2ea1858cb734a3863f#commitcomment-44152002) to link the patch on the CVE page.
