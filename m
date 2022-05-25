From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Wed, 25 May 2022 08:40:56 +0000
Message-ID: <130555.c1136963241@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-1136963241
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know we're going really off-topic here, but when I try to run tzupdate, it tells my my timezone Europe/Helsinki "is not available on your operating system" :D Now I wonder where timezone information is supposed to come from....

EDIT: Installing tzupdate as a one-shot service works. Woot
