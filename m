From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see the documentation in Evince
Date: Fri, 10 Sep 2021 14:48:20 +0000
Message-ID: <137269.c916961976@nixpkgs.nixlore.dev>
In-Reply-To: <137269@nixpkgs.nixlore.dev>
References: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269#issuecomment-916961976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have yelp installed? Help is an optional feature so we do not add yelp as a dependency. I guess it would be nice to only show Help menu item when yelp is available or to show a warning but that would require patching every app.
