From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set platforms.unix for buildGoModule
Date: Fri, 05 May 2023 16:06:08 +0000
Message-ID: <225362.c1536471353@nixpkgs.nixlore.dev>
In-Reply-To: <225362@nixpkgs.nixlore.dev>
References: <225362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225362#issuecomment-1536471353
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius this change is a no-op. It doesn't actually change anything for `linux` and `darwin`.
