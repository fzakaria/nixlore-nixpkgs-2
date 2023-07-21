From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.6.7.0 -> 4.9.0.0
Date: Fri, 21 Jul 2023 19:10:10 +0000
Message-ID: <220903.c1646135816@nixpkgs.nixlore.dev>
In-Reply-To: <220903@nixpkgs.nixlore.dev>
References: <220903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220903#issuecomment-1646135816
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't compiled by cachix probably due to platforms being strings instead of platforms.linux like defined types, can you please look into that?
