From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Fri, 02 Dec 2022 06:57:16 +0000
Message-ID: <163117.c1334833357@nixpkgs.nixlore.dev>
In-Reply-To: <163117@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#issuecomment-1334833357
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a gcc issue, which is indeed fixed, however clang is still somehow affected, https://bugzilla.redhat.com/show_bug.cgi?id=1950244
