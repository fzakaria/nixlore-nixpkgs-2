From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Sun, 21 Nov 2021 00:20:45 +0000
Message-ID: <144553.c974731555@nixpkgs.nixlore.dev>
In-Reply-To: <144553@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#issuecomment-974731555
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future work: I think it would be awesome if there would be a test that tests the federation between different matrix servers. So you can specify a list of servers (even mixing different implementations) then a script will create a room for users from each of them and then it's tested whether the federation works properly.
