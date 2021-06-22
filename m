From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Tue, 22 Jun 2021 23:00:07 +0000
Message-ID: <103160.c866391340@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866391340
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready to merge from my side.

For the internal compiler error failure on `aarch64-linux` failure in https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866388610, should I disable that arch, or leave it on so we can see if a future compiler upgrade will auto-fix it?
