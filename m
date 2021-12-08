From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Wed, 08 Dec 2021 12:05:30 +0000
Message-ID: <105038.c988754030@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-988754030
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic debugging! 

Unfortunately for python 3.9 this fix was revoked (for other reasons) in https://github.com/NixOS/nixpkgs/commit/ad1968a455635b41af0c301c5621329c1e31cf6f
