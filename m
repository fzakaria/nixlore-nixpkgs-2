From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: enable with glibc fix
Date: Wed, 04 May 2022 07:13:55 +0000
Message-ID: <169396.c1116996298@nixpkgs.nixlore.dev>
In-Reply-To: <169396@nixpkgs.nixlore.dev>
References: <169396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169396#issuecomment-1116996298
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenMW worked correctly,  but tes3mp refuse to connect to any server (tested with server on version 0.8.1, 0.8.0 or 0.7-alpha) when using the server browser (while out of scope of this PR, it should be a good idea to provide all three version of tes3mp, as the server need a matching client version)
