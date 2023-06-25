From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 5.6.1-59.184 -> 5.7.0-61.129
Date: Sun, 25 Jun 2023 23:27:02 +0000
Message-ID: <232415.r1497237305@nixpkgs.nixlore.dev>
In-Reply-To: <232415@nixpkgs.nixlore.dev>
References: <232415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232415#pullrequestreview-1497237305
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This mostly looks good, but please change the commit message to follow our guidelines:
`pname: $old_version -> $new_version`

and spilt it out into two independent commits, one for each package.
