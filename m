From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix undefined reference to 'crypt'
Date: Fri, 04 Nov 2022 17:42:27 +0000
Message-ID: <199440.c1303935822@nixpkgs.nixlore.dev>
In-Reply-To: <199440@nixpkgs.nixlore.dev>
References: <199440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199440#issuecomment-1303935822
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Ah, unfree. Can someone say whether this builds okay on darwin then?
>
> I can run a quick test for x86_64-darwin. I don't have a aarch64-darwin machine available.

Successfully built both `ldmud` and `ldmud-full` on `x86_64-darwin`. Updated PR desc checkboxes.
