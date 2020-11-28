From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjson-rpc-cpp: 0.7.0 -> 1.3.0, fix build
Date: Sat, 28 Nov 2020 16:48:51 +0000
Message-ID: <98072.c735254848@nixpkgs.nixlore.dev>
In-Reply-To: <98072@nixpkgs.nixlore.dev>
References: <98072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98072#issuecomment-735254848
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also be updated to use libmicrohttpd_0_9_70 once #105242 is merged - 0.9.71 made a breaking change to the interface, and it seems to have broken a number of things
