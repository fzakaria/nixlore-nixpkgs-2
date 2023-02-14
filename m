From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhs: fix #208002 add chromium dependency
Date: Tue, 14 Feb 2023 04:38:24 +0000
Message-ID: <216224.c1429103683@nixpkgs.nixlore.dev>
In-Reply-To: <216224@nixpkgs.nixlore.dev>
References: <216224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216224#issuecomment-1429103683
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the changes into two commits
1. vhs: remove redundant buildInputs
2. vhs: add chromium to wrapper
