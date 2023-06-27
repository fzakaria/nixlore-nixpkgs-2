From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Tue, 27 Jun 2023 18:49:37 +0000
Message-ID: <240170.c1610046353@nixpkgs.nixlore.dev>
In-Reply-To: <240170@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#issuecomment-1610046353
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find too much documentation on best practices for these kind of build-time target tunable's. This attaches it to an extra argument `useConfig` but if there is a more idiomatic way to do this (or if this should be another package altogether) please let me know.
