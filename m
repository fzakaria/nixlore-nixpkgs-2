From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Text and images are cut-off
Date: Mon, 24 Aug 2020 16:52:30 +0000
Message-ID: <95749.c679244904@nixpkgs.nixlore.dev>
In-Reply-To: <95749@nixpkgs.nixlore.dev>
References: <95749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95749#issuecomment-679244904
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed reverting that commit, or just specifying Qt 5.12 for keepassxc works fine. See 7ff4990a96146df4abb45d9c6ca6504694cae39e.
