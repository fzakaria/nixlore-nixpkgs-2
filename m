From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Thu, 30 Mar 2023 14:33:11 +0000
Message-ID: <186917.rc1153358860@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.5c301475fca3@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.5c301475fca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r1153358860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -256,6 +256,13 @@
> [...]
>        </listitem>
> +      <listitem>
> +        <para>
> +          <link xlink:href="https://alphacephei.com/vosk/">vosk</link>,
> +          an offline speech recognition service. Available as
> +          <link linkend="opt-services.vosk.enable">services.vosk</link>.
> +        </para>
> +      </listitem>

Please rebase and delete this change because the file got deleted
