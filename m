From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 18 May 2022 13:59:16 +0000
Message-ID: <171418.c1130053348@nixpkgs.nixlore.dev>
In-Reply-To: <171418@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#issuecomment-1130053348
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Ah I didn't realize `staging-next` was restricted. This should be documented in the nixpkgs manual, currently it suggests that merging `staging` into `staging-next` when the latter is already in master (as it is now) is fine to do.
