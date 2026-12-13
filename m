From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] npmHooks: Use concatTo for improved structuredAttrs handling
Date: Sun, 13 Dec 2026 00:32:16 +0000
Message-ID: <487096.rc4901468201@nixpkgs.nixlore.dev>
In-Reply-To: <487096.rc4901366196@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev> <487096.rc4901366196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096#discussion_r4901468201
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodejsInstallExecutables/hook.sh b/pkgs/by-name/no/nodejsInstallExecutables/hook.sh

That means they are already broken in structuredAttrs-shaped ways. That is good so they can be fixed.
