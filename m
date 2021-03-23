From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 23 Mar 2021 00:32:35 +0000
Message-ID: <116549.c804495788@nixpkgs.nixlore.dev>
In-Reply-To: <116549@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#issuecomment-804495788
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What processes are going to call the patched function?

I think this is likely the only approach that will work, but path trickey usually ends, so I have to make sure there's no other way. 😅
