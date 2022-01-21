From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-21.11] mesa: 21.2.5 - > 21.2.6
Date: Fri, 21 Jan 2022 20:00:52 +0000
Message-ID: <156087.c1018818729@nixpkgs.nixlore.dev>
In-Reply-To: <156087@nixpkgs.nixlore.dev>
References: <156087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156087#issuecomment-1018818729
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine. Why didn't you cherry-pick -x 63a370df6fed838d8850d6d874342c69a91ccf10 though? (I don't mind but it's usually a good idea and our policy to reference the original commit to track changes. Ideally also with `Reason:` but few use that. https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches)
