From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas fails with build when using withPAM=false
Date: Wed, 02 Nov 2022 15:51:18 +0000
Message-ID: <198993.c1300739333@nixpkgs.nixlore.dev>
In-Reply-To: <198993@nixpkgs.nixlore.dev>
References: <198993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198993#issuecomment-1300739333
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks - adding `libxcrypt` as you suggest fixes it for me :-)
