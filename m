From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvme: 1.1 -> 1.2
Date: Sat, 29 Oct 2022 13:47:15 +0000
Message-ID: <198348.c1295841733@nixpkgs.nixlore.dev>
In-Reply-To: <198348@nixpkgs.nixlore.dev>
References: <198348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198348#issuecomment-1295841733
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to drop the `libuuid` dependency on both packages, and should both into a single PR. shouldn't be that hard.
