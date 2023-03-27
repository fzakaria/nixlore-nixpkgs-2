From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Mon, 27 Mar 2023 23:17:31 +0000
Message-ID: <222423.c1485986339@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1485986339
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is better solved with overlays, you can avoid multiple java versions using overlays with a bit of effort too.
