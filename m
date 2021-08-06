From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gajim: Add dependency on libappindicator-gtk3
Date: Fri, 06 Aug 2021 15:49:35 +0000
Message-ID: <132908.c894351051@nixpkgs.nixlore.dev>
In-Reply-To: <132908@nixpkgs.nixlore.dev>
References: <132908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132908#issuecomment-894351051
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it likely that this plugin will ever need other libraries? What is the closure size difference? 

(I think the current flag name is too long, and also maybe it is simpler to just enable the dependency unconditionally if it is small enough)
