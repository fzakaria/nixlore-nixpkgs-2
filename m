From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: 3.14.1 -> 3.15.1
Date: Tue, 09 Mar 2021 19:15:59 +0000
Message-ID: <115574.c794330017@nixpkgs.nixlore.dev>
In-Reply-To: <115574@nixpkgs.nixlore.dev>
References: <115574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115574#issuecomment-794330017
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this should be marked as x86-64 only, since it's looking for SSE headers.
