From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scalapack: 2.1.0 -> 2.2.0
Date: Mon, 07 Feb 2022 10:50:12 +0000
Message-ID: <158051.c1031330122@nixpkgs.nixlore.dev>
In-Reply-To: <158051@nixpkgs.nixlore.dev>
References: <158051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158051#issuecomment-1031330122
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the ILP64 interface also require MPI to be built with 8 byte integers? Or does it work with standard 4-byter integer MPI? I didn't understand the upstream changes completely.
