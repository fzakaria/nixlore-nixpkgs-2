From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Fri, 15 Jul 2022 06:07:13 +0000
Message-ID: <181431.c1185207645@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1185207645
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now also successfully tested building and running `fish` on Darwin with this change on `master`, which includes the stdenv rebuild.
