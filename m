From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: Fix build error on AVX platform
Date: Mon, 07 Nov 2022 12:19:45 +0000
Message-ID: <200003.c1305525619@nixpkgs.nixlore.dev>
In-Reply-To: <200003@nixpkgs.nixlore.dev>
References: <200003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200003#issuecomment-1305525619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see changes to libxcrypt cause quite a number of rebuilds, so I wonder:

If it just fixes a warning, can we wait for the next release?
