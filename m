From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:37:47 +0000
Message-ID: <96534.c682477800@nixpkgs.nixlore.dev>
In-Reply-To: <96534@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534#issuecomment-682477800
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just noise in the build output of `buildGoPackage`, it would only be useful for 2 packages in total.
