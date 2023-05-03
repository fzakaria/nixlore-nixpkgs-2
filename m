From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audiotube 23.04 broken
Date: Wed, 03 May 2023 13:18:05 +0000
Message-ID: <228179.c1533017188@nixpkgs.nixlore.dev>
In-Reply-To: <228179@nixpkgs.nixlore.dev>
References: <228179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228179#issuecomment-1533017188
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a weird bug. I'm not sure if it has to do with the TLS version anymore. I tried using ytmusicapi from python CLI, it worked. I tried to copy the code where they do C++ <-> Python FFI and call into YTMusic, it still worked.
