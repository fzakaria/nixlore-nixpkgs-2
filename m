From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: remove jre override, use jre_headless
Date: Thu, 01 Oct 2020 13:07:13 +0000
Message-ID: <99255.c702121791@nixpkgs.nixlore.dev>
In-Reply-To: <99255@nixpkgs.nixlore.dev>
References: <99255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99255#issuecomment-702121791
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also an update from jre8 to 14. Is that intended? Any downsides with that? I can only test if it compiles but thought it might be worth mentioning.

since it compiles + runs it seems happy with 14 (and as @aanderse say its just build-time dependency)
