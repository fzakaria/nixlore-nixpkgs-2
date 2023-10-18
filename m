From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 18 Oct 2023 15:19:39 +0000
Message-ID: <243094.c1768720893@nixpkgs.nixlore.dev>
In-Reply-To: <243094@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#issuecomment-1768720893
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software advertises itself as a "fully static" dashboard (https://gethomepage.dev/v0.7.3/) that is configurable with yaml, but when I look here I find it runs node as a service and lacks declarative configuration support?

Can we add a NixOS settings option?
