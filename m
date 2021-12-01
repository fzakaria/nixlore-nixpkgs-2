From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: set platforms to all
Date: Wed, 01 Dec 2021 08:16:59 +0000
Message-ID: <148051.c983396676@nixpkgs.nixlore.dev>
In-Reply-To: <148051@nixpkgs.nixlore.dev>
References: <148051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148051#issuecomment-983396676
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's the vulkan dependency. I'll have to `optional` it. I'll mark this as draft for now
