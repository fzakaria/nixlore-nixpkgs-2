From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally-models: init
Date: Sun, 27 Aug 2023 20:36:00 +0000
Message-ID: <251119.rc1306719476@nixpkgs.nixlore.dev>
In-Reply-To: <251119@nixpkgs.nixlore.dev>
References: <251119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251119#discussion_r1306719476
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/bergamot-models/models.json b/pkgs/misc/bergamot-models/models.json
> @@ -0,0 +1,382 @@
> [...]
> +            "API": 1,
> +            "checksum": "28deea86d2a02102a7fedf19391a7628386f01f1f532d430306a9728dc5ec2d6",
> +            "url": "https://data.statmt.org/bergamot/models/fren/enfr.student.tiny11.tar.gz",
> +            "name": "English-French tiny",
> +            "code": "en-fr-tiny"
> +        }
> +    ]
> +}

(The "editor config" PR check fails because it wants a new line here. But it
does not make sense since this is an automatically-generated upstream JSON).
