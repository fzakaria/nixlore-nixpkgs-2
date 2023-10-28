From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Sat, 28 Oct 2023 17:15:52 +0000
Message-ID: <260776.c1783874402@nixpkgs.nixlore.dev>
In-Reply-To: <260776@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#issuecomment-1783874402
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this does not make the feature freeze, then a backport would be rather smart, to not cause a massive amount backport conflicts once the fixes comes rolling in
