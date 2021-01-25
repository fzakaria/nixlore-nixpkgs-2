From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications attribute is not defined
Date: Mon, 25 Jan 2021 09:43:38 +0000
Message-ID: <110617.c766689030@nixpkgs.nixlore.dev>
In-Reply-To: <110617@nixpkgs.nixlore.dev>
References: <110617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110617#issuecomment-766689030
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also possible there's a scoping mistake. `plasma5Packages.kdeApplications.ark` will also work.
