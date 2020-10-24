From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Sat, 24 Oct 2020 19:35:38 +0000
Message-ID: <101223.c716044429@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-716044429
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine here.

![screenshot](https://user-images.githubusercontent.com/16958511/97091912-a4f79c00-1669-11eb-8c0e-f7673975b4e3.png)

Tested on 20.09.

`$ nixos-version --json | jq ''`

```json
{
  "configurationRevision": "98ed418720e329a69a310e277f45b1430540b937",
  "nixosVersion": "20.09.20201020.05334ad",
  "nixpkgsRevision": "05334ad78526ead39af85f846515606d9f052a11"
}
```
