From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] Python fixes
Date: Mon, 01 Mar 2021 00:30:39 +0000
Message-ID: <114639.c787558792@nixpkgs.nixlore.dev>
In-Reply-To: <114639@nixpkgs.nixlore.dev>
References: <114639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114639#issuecomment-787558792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, I pushed the fixes for `ptpython` because they were blocking nixos tests https://github.com/NixOS/nixpkgs/pull/114452/commits/00e61cf60efa10f7bb939ed9a3ee0ef18556c6bf

EDIT: however, it looks like you removed `docopt` which is still useful. Sorry for causing you the need to rebase
