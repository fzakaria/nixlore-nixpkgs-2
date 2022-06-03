From: "iNecas" <iNecas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 11:17:57 +0000
Message-ID: <174072.c1145861834@nixpkgs.nixlore.dev>
In-Reply-To: <174072@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#issuecomment-1145861834
X-GitHub-Login: iNecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:  on getting this in, seems like it's been a while since `libimobiledevice` repos got tagged officially and master contains some very important fixes, such as https://github.com/libimobiledevice/ifuse/issues/63. I can confirm working with app directories is broken in current nix `libimobiledevice` version, while works when using latest upstream.
