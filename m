From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.4.0 -> 1.5.0
Date: Mon, 24 Jan 2022 12:59:38 +0000
Message-ID: <156418.c1020073690@nixpkgs.nixlore.dev>
In-Reply-To: <156418@nixpkgs.nixlore.dev>
References: <156418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156418#issuecomment-1020073690
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree with your patch for reintroducing `tlp-sleep.service`, won't it be easier for us to support if we moved to upstream solution? I don't see much merit from the patch for us maintainers, and sleep scripts should work fine on NixOS (not sure though...).
