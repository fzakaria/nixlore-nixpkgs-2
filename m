From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.nbclient` does not work: `import nbclient` fails
Date: Wed, 04 May 2022 18:34:43 +0000
Message-ID: <171493.c1117674010@nixpkgs.nixlore.dev>
In-Reply-To: <171493@nixpkgs.nixlore.dev>
References: <171493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171493#issuecomment-1117674010
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tried something similar in https://github.com/NixOS/nixpkgs/pull/171563. Lots of other things to fix and upgrade, but I didn't manage to find a way to fix this `import nbclient` issue.
