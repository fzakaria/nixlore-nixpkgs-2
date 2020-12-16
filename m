From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 09:41:33 +0000
Message-ID: <106995.r553511183@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#pullrequestreview-553511183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution klemens. How do you intend that I have users directories remain `0750` after this is merged? It is important that I retain the ability to effectively set the mode of home directories.
