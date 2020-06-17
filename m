From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 11.3 -> 12.0
Date: Wed, 17 Jun 2020 16:26:03 +0000
Message-ID: <89492.c645478192@nixpkgs.nixlore.dev>
In-Reply-To: <89492@nixpkgs.nixlore.dev>
References: <89492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89492#issuecomment-645478192
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically I switched to JDK 11 since it's the latest LTS release.
That might break existing installations when using java 8 projects. I guess adding that information in the release notes could make sense?
