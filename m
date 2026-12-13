From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eliot: 1.18.1 -> 1.19.0
Date: Sun, 13 Dec 2026 08:16:00 +0000
Message-ID: <601726.rc4903104726@nixpkgs.nixlore.dev>
In-Reply-To: <601726.patch.a160efd478a7@nixpkgs.nixlore.dev>
References: <601726@nixpkgs.nixlore.dev> <601726.patch.a160efd478a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601726#discussion_r4903104726
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213081600.V2BTaNHDHxIENKetT22AxNpqp3MtTDj9eRNJBCrsPq8@z>

> diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
> @@ -29,14 +29,14 @@
>  
>  buildPythonPackage (finalAttrs: {

i think meteorjson versioneer can be removed  https://github.com/itamarst/eliot/commit/717c894c5695197310a5dc82130983941632c18d https://github.com/itamarst/eliot/commit/5f2b5b0c9c2374e0a17fefa2d3d463a9f6578c9a
