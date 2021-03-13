From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: options-docbook fails because of nextcloud18
Date: Sat, 13 Mar 2021 13:16:49 +0000
Message-ID: <116159.c798361260@nixpkgs.nixlore.dev>
In-Reply-To: <116159@nixpkgs.nixlore.dev>
References: <116159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116159#issuecomment-798361260
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be sufficient to remote `nextcloud18` from `relatedPackages` in the module. Do you want to file a patch? :)
