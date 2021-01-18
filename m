From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theHarvester: 3.1 -> 3.2.2
Date: Mon, 18 Jan 2021 06:54:20 +0000
Message-ID: <109667.rc559348402@nixpkgs.nixlore.dev>
In-Reply-To: <109667.rc559256762@nixpkgs.nixlore.dev>
References: <109667@nixpkgs.nixlore.dev> <109667.rc559256762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109667#discussion_r559348402
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
> @@ -12,8 +15,26 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    propagatedBuildInputs = with python3.pkgs; [

Thanks, @SuperSandro2000
