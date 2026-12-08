Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741665;
	b=wuFXtCYJwGCU8JdwfHXtcYWkLo6MNmbfofv2y1SyOBWFMbvMGbUjUecNvuwKm9fG6/6A
	 dGO5cOJ64uT41WjMV7CIa7Y3N8RzwqAosVQae8W+fZO12h2pTFV5h/d/CWcuPzDJc/uas
	 tkqxxpi8rdU10kCMFI+vxb3XLu89OmKpKlU5QlFjN7xrndnyhiBCayH8hEBzJgrEZqiRA
	 hkag/WtZMMpX4Ns4CQihk7GpoKhtxOLqaalqbcd08xSfNl6DYO13cElZ3NbiReStop/IX
	 sIhZFyZ71D+r+a+Pi2Ov4aeE4SyGUTfxSNbgmmt2E35B5B2nyPJfzD6jZXIsfPrDOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741665;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=Qb6LeUDMYQMSHKd77Q6eNCB0ieQzx2BKwDjfTnKQiXw=;
	b=iRF9fP+JJAzNHm8gyOz35z27Awu5hhUlDXpqlJovbTx3NWJqRxqsXTveHuPgWPVyeFdF
	 FLIWY1ak/8sdhSy4vZ3l8taEVZKOmemFfAryCBX3NRwsKxXinppQXn8dgZVMaaH+MsOQz
	 NuaTc8dvUjYfVTxzbb2QZjFvOFeWxsBLp7eQ7fEqRwtlrObOoOrnK8o9Amr+QCxiDPPfs
	 wVa09x5zqcYN+xTUd6NugN+25oiqh72mnlyoSvYnOymMt1pJ9hEw4xo8+SLwJLc7H2uv+
	 2Jl4+GjQhPrBMxCK5AIBveKM4QlB3g3R/jAdivC6Ej4HdYH3IlEX1HxDwy0+iFpEaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b="UK1JluS/";
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCB5606A333;
	Tue,  8 Dec 2026 14:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCB5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=UK1JluS/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=Qb6LeUDMYQMSHKd77Q6eNCB0ieQzx2BKwDjfTnKQiXw=; b=UK1JluS/OfNcclvVjdb/X9gtqh
	OxLWzH1y5WQmZ8PtGdwY2RnR4FyoswXUt109VYrq4+8/1eHy9Pq/e8F46iOsbu5XVLTOR49HlbOzc
	4hJFUs7l00XgxEciqdw8GPbiofetM460XCWo+28yfhUlTzAV1dSDkWSX6WXWmt3bm+nlrLxvUftJS
	BXDyP3ulf+r/IlvbyN6v6AYlOLEx4SNwjB7YjKlCTG1lSeBEoWQnroCUS5Gxd7ZT85SYVApYYoo04
	1aaWy2mqf+5gWFtcwtJbjbIbjwGFWP1ywI4QnNpP9de8hO3hGbJAjt2AlSY+W+Y1bwPiK7sqRkABc
	VTsUyywQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xawaF-0006gN-0O;
	Tue, 08 Dec 2026 15:54:23 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xawaE-000B5d-2a;
	Tue, 08 Dec 2026 15:54:22 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject:
 Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: add support for
 USB5734 hub
Date: Tue, 08 Dec 2026 15:54:21 +0100
Message-ID: <8328560.DvuYhMxLoT@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <sashiko-outbox-256071@kernel.org>
References:
 <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
 <sashiko-outbox-256071@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Am Dienstag, 8. Dezember 2026, 10:24:38 Mitteleurop=C3=A4ische Normalzeit s=
chrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: usb: microchip,usb5744: allOf omits
>   microchip,usb5734
> --
>=20
> commit 2c82fed9e0dcfdb0b04507a6003b51641a3818f3
> Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
>=20
> This commit adds the USB5734 hub controller compatible strings to the
> microchip,usb5744 devicetree binding schema and updates its title.
>=20
> > diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.ya=
ml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> > index c68c04da33998..6991bf5c540fd 100644
> > --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> > +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
>=20
> [ ... ]
>=20
> > @@ -22,6 +22,9 @@ maintainers:
> >  properties:
> >    compatible:
> >      enum:
> > +      - usb424,2734
> > +      - usb424,5734
> > +      - microchip,usb5734
> >        - usb424,2744
> >        - usb424,5744
> >        - microchip,usb5744
>=20
> [Severity: Medium]
> Does the allOf conditional below also need to match microchip,usb5734?
>=20
> Right now it only checks for const: microchip,usb5744, so a
> microchip,usb5734 node falls into the else branch referencing
> /schemas/usb/usb-device.yaml.  That unconditionally fails dtbs_check
> validation because usb-device.yaml requires a usbVID,PID compatible.
>=20
> Skipping the then branch also leaves USB-only properties like reset-gpios
> and vdd-supply allowed on microchip,usb5734 I2C nodes.  Using an enum with
> both microchip,usb5734 and microchip,usb5744 in the allOf condition would
> handle both.

That's correct. Will fix in v2.

Best regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


