From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: fix installed tests
Date: Thu, 03 Dec 2020 00:47:48 +0000
Message-ID: <105272.c737586316@nixpkgs.nixlore.dev>
In-Reply-To: <105272@nixpkgs.nixlore.dev>
References: <105272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105272#issuecomment-737586316
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this make sense, or should I keep it as wrapProgram? This way the installedTests closure is only 6kb bigger.
