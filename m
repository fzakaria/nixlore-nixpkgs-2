From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipboard-jh: 0.6.0 -> 0.7.0
Date: Fri, 05 May 2023 13:51:06 +0000
Message-ID: <230104.rc1186122316@nixpkgs.nixlore.dev>
In-Reply-To: <230104.rc1186113626@nixpkgs.nixlore.dev>
References: <230104@nixpkgs.nixlore.dev> <230104.rc1186113626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230104#discussion_r1186122316
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
> @@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Slackadays/clipboard";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ dit7ya ];

Is there any particular reason to why you merged this PR before we could add the changes you suggested to the commit? Because this change has made me somewhat confused.
