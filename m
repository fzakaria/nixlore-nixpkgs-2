From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker unable to unpack some in-the-wild tarballs
Date: Wed, 16 Nov 2022 08:51:39 +0000
Message-ID: <191137.c1316620730@nixpkgs.nixlore.dev>
In-Reply-To: <191137@nixpkgs.nixlore.dev>
References: <191137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191137#issuecomment-1316620730
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps bsdtar is an option. It also supports additional archive formats.
