From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Wed, 24 Nov 2021 13:42:34 +0000
Message-ID: <144306.c977890785@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#issuecomment-977890785
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to review this PR (`nixpkgs-review pr 144306) it starts downloading 3GB of data, and wants to build 9GB of files. Could we work on reducing depencies before going any further? Why does this package have such a huge closure?
