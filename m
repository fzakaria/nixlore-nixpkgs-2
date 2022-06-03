From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: init at 1.5.0
Date: Fri, 03 Jun 2022 01:13:56 +0000
Message-ID: <161942.c1145495831@nixpkgs.nixlore.dev>
In-Reply-To: <161942@nixpkgs.nixlore.dev>
References: <161942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161942#issuecomment-1145495831
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mongosh is kinda slow in support for newer node versions. I think keeping it separate from nodePackages would be good for maintenance.
