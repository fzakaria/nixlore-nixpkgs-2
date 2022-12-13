From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Tue, 13 Dec 2022 18:21:11 +0000
Message-ID: <205809.c1349441070@nixpkgs.nixlore.dev>
In-Reply-To: <205809@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#issuecomment-1349441070
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. The previous version I was looking at still passed git through to the fetcher.
