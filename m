From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Mon, 25 Sep 2023 17:16:39 +0000
Message-ID: <256548.c1734161592@nixpkgs.nixlore.dev>
In-Reply-To: <256548@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#issuecomment-1734161592
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd like, you can just define it the old way, and avoid `pkgs/by-name`:

![2023-09-25_19-14](https://github.com/NixOS/nixpkgs/assets/89321978/e556f8de-8c1d-487a-aee9-b4c55814d8fa)

Here's the [link](https://github.com/NixOS/nixpkgs/blob/f4822bb295ea194a1278af287771c615636cbcbf/pkgs/by-name/README.md#manual-migration-guidelines) to that if you wanna read it.
