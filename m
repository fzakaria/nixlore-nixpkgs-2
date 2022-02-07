From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beautify aliases
Date: Mon, 07 Feb 2022 02:42:04 +0000
Message-ID: <157913.c1031017315@nixpkgs.nixlore.dev>
In-Reply-To: <157913@nixpkgs.nixlore.dev>
References: <157913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157913#issuecomment-1031017315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres please do major  0 rebuild refactors to master, doing merge conflicts on staging is incredibly error prone and exhausting. 

related: https://github.com/NixOS/nixpkgs/pull/158080
https://github.com/NixOS/nixpkgs/pull/158080/commits/46fd0afcb3474714eb73ab9ae576cfa1530afbcb
https://github.com/NixOS/nixpkgs/pull/158080/commits/9a16965c751b90e2674ba8bb8ec25582cf631f29
https://github.com/NixOS/nixpkgs/pull/158080/commits/bfd44c17cde6323627971899e61f59e8ede97c06

Also, looks like the sorting algorithm you used is different from `sort`, which I'm using to do merge conflicts
