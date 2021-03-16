From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pympress|python-gi missing GLIBC
Date: Tue, 16 Mar 2021 02:50:25 +0000
Message-ID: <115576.c799902563@nixpkgs.nixlore.dev>
In-Reply-To: <115576@nixpkgs.nixlore.dev>
References: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576#issuecomment-799902563
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this looks like a problem with libglib requiring a glibc version that isn't available..?
