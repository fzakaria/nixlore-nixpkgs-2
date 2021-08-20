From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Fri, 20 Aug 2021 19:50:21 +0000
Message-ID: <134917.c902919690@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-902919690
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most failures seem to be due to `libbfd` which has a broken patch. Investigating.
