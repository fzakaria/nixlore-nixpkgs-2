From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: build with vendored xxhash for now
Date: Wed, 15 Jun 2022 14:00:06 +0000
Message-ID: <177750.c1156512825@nixpkgs.nixlore.dev>
In-Reply-To: <177750@nixpkgs.nixlore.dev>
References: <177750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177750#issuecomment-1156512825
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other things seems to have built fine, but it looks like the installer tests are broken on staging-next so it can't go in as is anyway. Going to close this then and let's get xxhash fixed.
