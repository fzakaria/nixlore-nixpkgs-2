From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wifi-hotspot: init at 4.4.0
Date: Sat, 09 Apr 2022 18:47:31 +0000
Message-ID: <136973.c1094105321@nixpkgs.nixlore.dev>
In-Reply-To: <136973@nixpkgs.nixlore.dev>
References: <136973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136973#issuecomment-1094105321
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse One of the packaged GUI applications of this program uses PolicyKit to run the backend script `create_ap` with root permissions. How do I package and use these [polkit scripts](https://github.com/lakinduakash/linux-wifi-hotspot/tree/master/src/scripts/policies)?
