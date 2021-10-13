From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: Don't pass cc from buildPackages as nativeBuildInputs
Date: Wed, 13 Oct 2021 17:52:43 +0000
Message-ID: <141380.c942570226@nixpkgs.nixlore.dev>
In-Reply-To: <141380@nixpkgs.nixlore.dev>
References: <141380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141380#issuecomment-942570226
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed this in my own expressions elsewhere. This broke cross for the regular nixpkgs use case.
