From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add response file support when compiling with clang
Date: Fri, 26 Feb 2021 08:05:28 +0000
Message-ID: <112449.c786481924@nixpkgs.nixlore.dev>
In-Reply-To: <112449@nixpkgs.nixlore.dev>
References: <112449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112449#issuecomment-786481924
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does macOS reserves a smaller stack for arguments compared to Linux? Is the motivation to only do this for clang that we use clang on macOS?
