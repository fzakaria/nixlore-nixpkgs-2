From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pulumi: fix hash
Date: Mon, 17 Oct 2022 11:20:26 +0000
Message-ID: <196039.c1280702402@nixpkgs.nixlore.dev>
In-Reply-To: <196039@nixpkgs.nixlore.dev>
References: <196039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196039#issuecomment-1280702402
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. It's because #196178 was merged in the meantime, so now the hash doesn't match with the version again. I changed it to the new value now.
