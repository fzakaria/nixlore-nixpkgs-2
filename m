From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-server NixOS test fails
Date: Mon, 30 Nov 2020 22:02:17 +0000
Message-ID: <105472.c736082946@nixpkgs.nixlore.dev>
In-Reply-To: <105472@nixpkgs.nixlore.dev>
References: <105472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105472#issuecomment-736082946
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a fix, apparently this is related to 4e9f7bbf8573d07f7b0c87d97c026cd4aad5a758.

cc @zowoq who's the author of that change. Do you know a better solution for this than this temporary fix? :)
