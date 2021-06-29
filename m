From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: move libxml2 to propagatedBuildInputs
Date: Tue, 29 Jun 2021 13:51:05 +0000
Message-ID: <128586.c870618839@nixpkgs.nixlore.dev>
In-Reply-To: <128586@nixpkgs.nixlore.dev>
References: <128586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128586#issuecomment-870618839
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically speaking there is probably also the option of having llvm-for-static package which propagates the static output of LLVM and the necessary dependencies?
