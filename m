From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.9.2 -> 1.9.3
Date: Sat, 19 Aug 2023 05:57:42 +0000
Message-ID: <249869.c1684843508@nixpkgs.nixlore.dev>
In-Reply-To: <249869@nixpkgs.nixlore.dev>
References: <249869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249869#issuecomment-1684843508
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.9.3 has a critical crash due to https://github.com/hashicorp/packer/issues/12591, 1.9.4 is out with the fix.
