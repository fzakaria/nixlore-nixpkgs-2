From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{,-bin}-unwrapped: 101.0 -> 101.0.1
Date: Thu, 09 Jun 2022 18:44:15 +0000
Message-ID: <176986.c1151477263@nixpkgs.nixlore.dev>
In-Reply-To: <176986@nixpkgs.nixlore.dev>
References: <176986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176986#issuecomment-1151477263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I picked this to 22.05, it broke netflix.  Ironically, the error message told me to use the latest Firefox to avoid issues.  (I immediately re-checked that Firefox one commit before the bump was OK.)  Well maybe my case was just an outlier; I expect that finding the exact cause would be very complicated.
