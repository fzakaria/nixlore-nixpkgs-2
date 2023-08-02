From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_jsonschema: init at unstable-2023-07-23
Date: Wed, 02 Aug 2023 16:48:56 +0000
Message-ID: <246803.c1662577173@nixpkgs.nixlore.dev>
In-Reply-To: <246803@nixpkgs.nixlore.dev>
References: <246803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246803#issuecomment-1662577173
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im ok with whatever you decide, im just trying to let you know up front how much of a burden it might be to maintain.
Im down with waiting whenever there is a new version of pgrx until you add an override for the particular version that this plugin is using (using overrideattrs so that we dont have to maintain serverla versions of pgrx in nixpkgs)

Feel free to ping me anytime you want me to take a look
