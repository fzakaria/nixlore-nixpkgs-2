From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: support cross compile
Date: Wed, 04 May 2022 16:02:41 +0000
Message-ID: <171348.c1117531355@nixpkgs.nixlore.dev>
In-Reply-To: <171348@nixpkgs.nixlore.dev>
References: <171348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171348#issuecomment-1117531355
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems non-no-op on native builds only because of missing-vs-empty, and I lack HW to test… But seems reasonable and safe
