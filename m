From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.26.0 -> 1.30.0
Date: Fri, 12 Mar 2021 17:35:18 +0000
Message-ID: <115421.c797644513@nixpkgs.nixlore.dev>
In-Reply-To: <115421@nixpkgs.nixlore.dev>
References: <115421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115421#issuecomment-797644513
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't think the `ModemManager` failure is related to any changes. I get the same problem on staging, reverting 53bf5c322d89912ed157ebbd2617ed9190bf801 fixes building.
