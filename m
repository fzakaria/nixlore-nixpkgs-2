From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esphome: 1.14.4 -> 1.14.5
Date: Thu, 02 Jul 2020 14:13:08 +0000
Message-ID: <91804.c653030321@nixpkgs.nixlore.dev>
In-Reply-To: <91804@nixpkgs.nixlore.dev>
References: <91804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91804#issuecomment-653030321
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded some of my esphome devices to 1.14.5. LGTM.

```
[16:11:50][D][api.connection:583]: Client 'Home Assistant 0.112.0 (172.23.42.122)' connected successfully!
[16:12:28][D][bme280.sensor:197]: Got temperature=26.0°C pressure=996.8hPa humidity=36.7%
[16:12:28][D][sensor:092]: '0ea3ab BME280 Temperature': Sending state 25.99000 °C with 1 decimals of accuracy
[16:12:28][D][sensor:092]: '0ea3ab BME280 Pressure': Sending state 996.77704 hPa with 1 decimals of accuracy
[16:12:28][D][sensor:092]: '0ea3ab BME280 Humidity': Sending state 36.69434 % with 1 decimals of accuracy
```
