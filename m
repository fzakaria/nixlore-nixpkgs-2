From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "root: fix build on aarch64-darwin"
Date: Thu, 27 Apr 2023 22:39:16 +0000
Message-ID: <228615.c1526655455@nixpkgs.nixlore.dev>
In-Reply-To: <228615@nixpkgs.nixlore.dev>
References: <228615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228615#issuecomment-1526655455
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank  This was reverted once before. Inconsistent default CXX standard between the platforms is definitely not the way to go.
