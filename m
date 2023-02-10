From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Fri, 10 Feb 2023 00:43:33 +0000
Message-ID: <211814.c1425023618@nixpkgs.nixlore.dev>
In-Reply-To: <211814@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#issuecomment-1425023618
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just set `badPlatforms = [ "aarch64-darwin" ];`, no one loves to debug darwin failures.
