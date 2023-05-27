From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] youtrack: 2022.3.65371 -> 2023.1.17582
Date: Sat, 27 May 2023 09:46:04 +0000
Message-ID: <231905.c1565309294@nixpkgs.nixlore.dev>
In-Reply-To: <231905@nixpkgs.nixlore.dev>
References: <231905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231905#issuecomment-1565309294
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally at least I don't like the upstream way (at least for the upgrade 2022.3 -> 2023.1) to make a backup and then restore it in the new installer.

but that's exactly how the migration path for new postgres major version works, as described in the nixos manual
