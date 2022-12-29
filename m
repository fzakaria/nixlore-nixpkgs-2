From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add mpv-unwrapped, gst_all_1.gst-plugins-base
Date: Thu, 29 Dec 2022 00:38:30 +0000
Message-ID: <207134.c1367001046@nixpkgs.nixlore.dev>
In-Reply-To: <207134@nixpkgs.nixlore.dev>
References: <207134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207134#issuecomment-1367001046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what you mean. The move of pango in gst base? Before it was always included for darwin and for linux when x was enabled which was always the case. Without it the build fails.
