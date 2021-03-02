From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Tue, 02 Mar 2021 08:25:42 +0000
Message-ID: <113932.c788718183@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-788718183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish seems to propagate build inputs. Why is it doing that? Packages should typically not propagate build inputs.
