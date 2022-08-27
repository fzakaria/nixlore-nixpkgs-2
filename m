From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davix: 0.8.0 -> 0.8.1
Date: Sat, 27 Aug 2022 06:44:40 +0000
Message-ID: <166828.c1229136198@nixpkgs.nixlore.dev>
In-Reply-To: <166828@nixpkgs.nixlore.dev>
References: <166828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166828#issuecomment-1229136198
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@advress I guess we could switch back to `fetchFromGitHub` since the message referring to the custom release tarball has gone in newer releases. Also upstream has fixes for MacOS builds which might re-enable it for us.
