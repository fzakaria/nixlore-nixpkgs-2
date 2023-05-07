From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: impure glibc error when building formats
Date: Sun, 07 May 2023 20:52:59 +0000
Message-ID: <230519.c1537537866@nixpkgs.nixlore.dev>
In-Reply-To: <230519@nixpkgs.nixlore.dev>
References: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519#issuecomment-1537537866
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think we can fix this. I suggest a revert and patch properly.
