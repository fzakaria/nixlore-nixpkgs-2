From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Sun, 18 Sep 2022 15:44:49 +0000
Message-ID: <191729.r1111559300@nixpkgs.nixlore.dev>
In-Reply-To: <191729@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#pullrequestreview-1111559300
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why `gtk2` support is included, it's been deprecated for a while now AFAIK. Doesn't seem worth the hastle to maintain in my opinion.
