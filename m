From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: remove
Date: Wed, 22 Mar 2023 06:58:10 +0000
Message-ID: <222422.c1479011084@nixpkgs.nixlore.dev>
In-Reply-To: <222422@nixpkgs.nixlore.dev>
References: <222422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222422#issuecomment-1479011084
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything looks good, but shouldn't we keep the possibility to override the icu for the next time something like what happened in .NET Core 3.1 did?

In such a case we can reference git history and bring back this code, I would prefer keeping it clean now that it's not needed.
