From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper doesn't cross compile
Date: Sun, 08 Aug 2021 10:37:37 +0000
Message-ID: <133113.c894777166@nixpkgs.nixlore.dev>
In-Reply-To: <133113@nixpkgs.nixlore.dev>
References: <133113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133113#issuecomment-894777166
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a duplicate of https://github.com/NixOS/nixpkgs/issues/116504

In particular, it says :

"Moving makeWrapper to nativeBuildInput might help for this." (and it did)
