From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Mon, 18 Dec 2023 20:56:29 +0000
Message-ID: <249836.c1861619634@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1861619634
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, we should get rid of it for bcachefs (it's only use) and just use the new ``UUID=`` mechanism.
