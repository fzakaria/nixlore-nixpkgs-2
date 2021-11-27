From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 27 Nov 2021 17:05:25 +0000
Message-ID: <144306.c980714003@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#issuecomment-980714003
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf the problem is rebuilding `graphicsmagick`. Any changes to the `graphicsmagick`-code causes huge rebuilds.
