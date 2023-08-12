From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-proxy: rename from dnscrypt-proxy2
Date: Sat, 12 Aug 2023 08:53:52 +0000
Message-ID: <248669.c1675799610@nixpkgs.nixlore.dev>
In-Reply-To: <248669@nixpkgs.nixlore.dev>
References: <248669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248669#issuecomment-1675799610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we not want to do have this in all-packages.nix instead and than start using dnscrypt-proxy again everywhere instead of dnscrypt-proxy2? Aliases can be disabled (i.e. we do this in ofborg).
