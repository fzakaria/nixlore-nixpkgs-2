From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: fix build
Date: Sun, 05 Dec 2021 06:57:21 +0000
Message-ID: <147756.c986177608@nixpkgs.nixlore.dev>
In-Reply-To: <147756@nixpkgs.nixlore.dev>
References: <147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147756#issuecomment-986177608
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it at runtime. Unfortunately, py2->3 conversions are more trickier. Do you have any suggestions to avoid such runtime breakage in the future?
