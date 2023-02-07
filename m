From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to access clang tools in clangStdenv
Date: Tue, 07 Feb 2023 03:22:31 +0000
Message-ID: <214945.c1420142686@nixpkgs.nixlore.dev>
In-Reply-To: <214945@nixpkgs.nixlore.dev>
References: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945#issuecomment-1420142686
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix might be moving clang-tools out of clangStenv.
