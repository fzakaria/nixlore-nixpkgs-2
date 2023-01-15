From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Sun, 15 Jan 2023 18:30:57 +0000
Message-ID: <210705.c1383219984@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1383219984
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the python dependencies are only listed in the [debian package](https://github.com/ceph/ceph/blob/6fec0c82d7bc3961943db56eb945b651f567b204/debian/ceph-mgr-dashboard.requires#L7).
