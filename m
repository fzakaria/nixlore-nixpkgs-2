From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Wed, 15 Dec 2021 06:31:50 +0000
Message-ID: <149519.c994367614@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-994367614
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the workaround. I've just tested and it is now working as the permission regression was **reverted** by 8eb814e964bb89e7f996258803626d5d1aa54726. Marking this as closed as this is no longer an issue.
