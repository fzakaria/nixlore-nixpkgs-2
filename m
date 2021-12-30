From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Thu, 30 Dec 2021 05:10:35 +0000
Message-ID: <146795.c1002875764@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-1002875764
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be fixed? Because [`systemPackages = [ pkgs.tetrd ];`](https://github.com/NixOS/nixpkgs/pull/146795/commits/5fabf399dc0aaf167ab0f32570279c93bbbab1e8#diff-35209b17171c21c45b771646355ad42716a9246807f1fae8aad0ca5b3009915fR8) is set by the NixOS module.
