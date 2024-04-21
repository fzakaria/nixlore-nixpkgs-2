From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: init at 0.21.1
Date: Sun, 21 Apr 2024 16:59:00 +0000
Message-ID: <220785.r2013481003@nixpkgs.nixlore.dev>
In-Reply-To: <220785@nixpkgs.nixlore.dev>
References: <220785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220785#pullrequestreview-2013481003
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package built:
svix-cli


```
$ results/svix-cli/bin/svix-cli
A CLI to interact with the Svix API.

Usage:
  svix [command]

Available Commands:
  application     List, create & modify applications
  authentication  Manage authentication tasks such as getting dashboard URLs
  completion      Generate the autocompletion script for the specified shell
  endpoint        List, create & modify endpoints
  event-type      List, create & modify event types
  export          Export data from your Svix Organization
  help            Help about any command
  import          Import data to your Svix Organization
  integration     List, create & modify integrations
  listen          Forward webhook requests a local url
  login           Interactively configure your Svix API credentials
  message         List & create messages
  message-attempt List, lookup & resend message attempts
  open            Quickly open Svix pages in your browser
  verify          Verify the signature of a webhook message
  version         Get the version of the Svix CLI

Flags:
      --color enum   auto|always|never (default auto)
  -h, --help         help for svix
  -v, --version      Get the version of the Svix CLI

Use "svix [command] --help" for more information about a command.
```
