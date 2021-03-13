From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix traefik test is flaky
Date: Sat, 13 Mar 2021 21:50:55 +0000
Message-ID: <115418.c798791201@nixpkgs.nixlore.dev>
In-Reply-To: <115418@nixpkgs.nixlore.dev>
References: <115418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115418#issuecomment-798791201
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this on traefik too -- it takes some time from serving 404s to being fully operational. Maybe there's some service endpoints that could be used instead? (Just spewing some ideas)
