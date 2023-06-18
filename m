From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Sun, 18 Jun 2023 14:12:19 +0000
Message-ID: <236916.r1485120474@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#pullrequestreview-1485120474
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution, feel free to ask questions and I will try answering them the best I can :D 

Also you should think about adding your self to the [maintainers-list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and after that add your self in the package metadata.
```nix
meta.maintainers = with lib.maintainers; [ your_nick_name ];```
