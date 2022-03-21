From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 98 uses incorrect wmclass
Date: Mon, 21 Mar 2022 13:15:41 +0000
Message-ID: <165107.c1073883046@nixpkgs.nixlore.dev>
In-Reply-To: <165107@nixpkgs.nixlore.dev>
References: <165107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165107#issuecomment-1073883046
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably just explicitly pass the right value to `wrapFirefox`.
