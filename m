From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Thu, 26 Oct 2023 19:42:57 +0000
Message-ID: <259964.c1781792146@nixpkgs.nixlore.dev>
In-Reply-To: <259964@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#issuecomment-1781792146
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact in the long run I think that ought to be the default, and packages ought to have to declare that they have a meaningful target platform in order to avoid this behavior. But I digress...

Yes we really need to do this. Let's make an issue for it. #263640
