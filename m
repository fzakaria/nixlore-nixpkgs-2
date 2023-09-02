From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate waf issues
Date: Sat, 02 Sep 2023 15:59:24 +0000
Message-ID: <248425.c1703873122@nixpkgs.nixlore.dev>
In-Reply-To: <248425@nixpkgs.nixlore.dev>
References: <248425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248425#issuecomment-1703873122
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression was that waf cross-compilation mostly worked. I got cross-compilation working for samba and its related dependencies (which all use waf) several years ago (#113263), and they have worked since then. Have you found packages other than `fomp` that fail?
