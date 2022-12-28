From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Wed, 28 Dec 2022 09:16:00 +0000
Message-ID: <207478.c1366494166@nixpkgs.nixlore.dev>
In-Reply-To: <207478@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#issuecomment-1366494166
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled yet unreleased upstreamed https://git.savannah.gnu.org/cgit/gawk.git/patch/?id=e0b7737930f8a677d3c509f8ce72b9130965ec0a patch. It disables pma for non-x86_64 darwins. Should help as well.
