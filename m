From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 04 Feb 2021 08:40:51 +0000
Message-ID: <105026.c773134000@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-773134000
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally I'd recommend to make this PR short and minimalistic, getting this to master (eventually), and then keep adding improvements in later iterations.

Agreed! I think it's worth sorting out the C toolchain to the point that ruby and python work, which I think the latest version accomplishes. The focus should now be on the things blocking merging.
