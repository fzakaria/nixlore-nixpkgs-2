From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grc: add support for absolute store paths
Date: Tue, 07 Nov 2023 09:52:54 +0000
Message-ID: <256581.c1798166142@nixpkgs.nixlore.dev>
In-Reply-To: <256581@nixpkgs.nixlore.dev>
References: <256581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256581#issuecomment-1798166142
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin This PR is completely unrelated to your request. Please create a separate issue or a PR if you want to see this added. 

It also seems like what you want is purely user-specific and depends entirely on the colourscheme, I'm not sure if we should patch something like this in Nixpkgs. I think the best solution here for you is to override the package locally just for yourself like in Peter's suggestion.
