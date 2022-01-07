From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_68: drop
Date: Fri, 07 Jan 2022 06:25:11 +0000
Message-ID: <153451.c1007171650@nixpkgs.nixlore.dev>
In-Reply-To: <153451@nixpkgs.nixlore.dev>
References: <153451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153451#issuecomment-1007171650
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @lostnet. It doesn't make sense to have a mozjs dependency that isn't actually used. For Duktape, maybe we can ask the upstream to cut a release.
