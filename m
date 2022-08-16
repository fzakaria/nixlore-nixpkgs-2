From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Tue, 16 Aug 2022 17:01:22 +0000
Message-ID: <176203.rc947034741@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#discussion_r947034741
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac/.editorconfig b/pkgs/tools/security/pinentry/mac/.editorconfig
> @@ -0,0 +1 @@
> +root = true

This is here to stop editorconfig from throwing errors on binary nib files.
