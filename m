From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hakrawler: init at 20201224-e39a514
Date: Mon, 28 Dec 2020 08:22:16 +0000
Message-ID: <107616.rc549257390@nixpkgs.nixlore.dev>
In-Reply-To: <107616.rc548974272@nixpkgs.nixlore.dev>
References: <107616@nixpkgs.nixlore.dev> <107616.rc548974272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107616#discussion_r549257390
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hakrawler/default.nix b/pkgs/tools/security/hakrawler/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "hakrawler";
> +    inherit rev;
> +    sha256 = "0wpqfbpgnr94q5n7i4zh806k8n0phyg0ncnz43hqh4bbdh7l1y8a";
> +  };
> +
> +  vendorSha256 = "18zs2l77ds0a3wxfqcd91h269g0agnwhginrx3j6gj30dbfls8a1";
> +
> +  doCheck = true;

Yes, it did. Not saving the file and I can force push all day long with no effect :wink:
