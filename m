From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: 3.11.6 -> 4.0.1
Date: Thu, 30 Jun 2022 21:38:54 +0000
Message-ID: <177052.c1171703481@nixpkgs.nixlore.dev>
In-Reply-To: <177052@nixpkgs.nixlore.dev>
References: <177052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177052#issuecomment-1171703481
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the extensions are being looked at in a wrong directory from phpfpm, I don't understand why it changed recently, any other changes @etu ?
