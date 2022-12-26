From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: olaris-server is missing ffmpeg dependency.
Date: Mon, 26 Dec 2022 21:51:08 +0000
Message-ID: <207877.c1365478224@nixpkgs.nixlore.dev>
In-Reply-To: <207877@nixpkgs.nixlore.dev>
References: <207877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207877#issuecomment-1365478224
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like the fork is no longer required: https://gitlab.com/olaris/olaris-server/-/commit/593a58b7b3ccfd35669c606a46448e192993a2dc. But this doesn't seem to be released yet. But probably is still a better option than packaging the custom ffmpeg.
