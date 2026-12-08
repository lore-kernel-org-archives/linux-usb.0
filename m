Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742769;
	b=NqmnpXmZtqlVvZndax719wzKceSwEiQI7o3J3it6356X3eFF8wfuCMY53II34mVq4CyI
	 AQlOtUUk7uZsALz4ZMC+5CTxdo5CIqevBKllVr5H87w56ZbK4kK5WtbuSuvKpixXLR1CY
	 tRWlsrS0L7nnB0wqEb3ZzIp4xs+y3GHziUDQwBn7RX59fS2Iioa+b+cRPvsFDCeWFNYXe
	 /pc6P3zVFzsIDyoSKIYtxFo6Bj83PnMxw3GAiFAjSMkQVkERWAi3rkSR0CgCKvgfhUF/N
	 OmGv/DEVqOlPkeh7Pi/eJUTm8oW9SZ4qS1A71ky3SRXtwig2Rnr27aZ/RAcwuGAKHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742769;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=AqDyPJxhgGhBDlazlRAgCDccQHPvH8cP3uwcO1a8BlQ=;
	b=wtKYJGCw0nNFWAdjwnI3q3ZtUt3aYm/c5N2tsWGTbCFqxrrqv9JjWO7r69tIt0DSyrS/
	 cgG8fzbb58DGsIMAj+uXaZtgJYmErLqERbxLkk8INquAfs9YcIUfCpeXN8jsAVJLeXBgd
	 bT8OrEPQXYHbCz1Pz+XYet/wIcoBDTd5Ucum+z5ytL/IMzmyxyQ5e09u9SHJ6JPGWDO+n
	 brB6cW6YXoV4FLReLr29Gkkc4ayzC2KnLmKZvI51ctyMcHldjKfpw1LOrb1MtjCaF4RIs
	 P517ki74rRwUvPSJ7/Rm444qKysWNtD0XsrhSf+0/bOqWx4HmTP1WTuCFvK5SygB59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=hhaJPSLL;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC8E606A32D;
	Tue,  8 Dec 2026 15:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=hhaJPSLL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=AqDyPJxhgGhBDlazlRAgCDccQHPvH8cP3uwcO1a8BlQ=; b=hhaJPSLLq9q0sbrJs5vGAJuQx5
	nRYvHzvGhHIKNATyDYX3Sbo2v2TKJSWL4qOSKzeZKQ8ti5IZJ3ez8NevY7E20DBxjPsgtQHxJ6AlD
	V6iJUgMSNrVCVro8JLIrIBZ6fR8v6ikIVssTK8hXEbv6MAC5ecYlYwxezhZyDp7Lj0O+KtG/4PruD
	6tboJ99oSJkaCcEzHPLsky8qKlmxXXMFiOSOjBoWjW8wTFonMEv4JJ6GZg30ml5dWwTTxoKfKu0OQ
	8MIH40gAutapTvAXpmiNsKuswaUtQmdr4MUKzEI1/uE1I5fNtEOzS79go3VHkGoL/SYtcl7CsorL+
	Vb/vLbcg==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaws3-000AI5-1q;
	Tue, 08 Dec 2026 16:12:47 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaws3-0006Wr-10;
	Tue, 08 Dec 2026 16:12:47 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject:
 Re: [PATCH v2 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744: increase
 reset-us time
Date: Tue, 08 Dec 2026 16:12:45 +0100
Message-ID: <5305595.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <sashiko-outbox-256088@kernel.org>
References:
 <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
 <sashiko-outbox-256088@kernel.org>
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

Am Dienstag, 8. Dezember 2026, 10:32:55 Mitteleurop=C3=A4ische Normalzeit s=
chrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] usb: onboard_usb_dev: missing USB5734 IDs in
>   onboard_dev_id_table
> - [Medium] usb: onboard_usb_dev: onboard_dev_probe() skips SMBus init
>   for USB5734
> - [Low] dt-bindings: usb: microchip,usb5744: missing usb5734 in allOf
>   check
> --
>=20
> commit ed2d4aa8adc5f3fc22464885630ff919cc4b2be9
> Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time
>=20
> This series adds Microchip USB5734 support to the microchip,usb5744
> binding and onboard_usb_dev driver, and increases the USB5734/USB5744
> reset pulse width to 10 us.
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
> [Severity: Low]
> Does the allOf conditional in microchip,usb5744.yaml also need to match
> microchip,usb5734?
>=20
> It currently checks only "const: microchip,usb5744", so an I2C node with
> compatible =3D "microchip,usb5734" falls into the else branch referencing
> usb-device.yaml and fails dtbs_check, while also allowing USB-only
> properties like reset-gpios and i2c-bus.
>=20
> > diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onbo=
ard_usb_dev.h
> > index ab99bf28649e0..695a60a1f37ef 100644
> > --- a/drivers/usb/misc/onboard_usb_dev.h
> > +++ b/drivers/usb/misc/onboard_usb_dev.h
>=20
> [ ... ]
>=20
> > @@ -176,8 +176,10 @@ static const struct of_device_id onboard_dev_match=
[] =3D {
> >  	{ .compatible =3D "usb424,2422", .data =3D &microchip_usb424_data, },
> >  	{ .compatible =3D "usb424,2514", .data =3D &microchip_usb2514_data, },
> >  	{ .compatible =3D "usb424,2517", .data =3D &microchip_usb424_data, },
> > +	{ .compatible =3D "usb424,2734", .data =3D &microchip_usb5744_data, },
> >  	{ .compatible =3D "usb424,2744", .data =3D &microchip_usb5744_data, },
> >  	{ .compatible =3D "usb424,4604", .data =3D &microchip_usb4604_data, },
> > +	{ .compatible =3D "usb424,5734", .data =3D &microchip_usb5744_data, },
> >  	{ .compatible =3D "usb424,5744", .data =3D &microchip_usb5744_data, },
> >  	{ .compatible =3D "usb451,8025", .data =3D &ti_tusb8020b_data, },
> >  	{ .compatible =3D "usb451,8027", .data =3D &ti_tusb8020b_data, },
>=20
> [Severity: Medium]
> Are product IDs 0x2734 and 0x5734 missing from onboard_dev_id_table in
> drivers/usb/misc/onboard_usb_dev.c?
>=20
> Because onboard_dev_usbdev_driver sets both id_table and match,
> usb_driver_applicable() requires an id_table match before binding.
> Without those entries, onboard_dev->udev_list stays empty for USB5734
> hubs, so onboard_dev_suspend() powers off and resets the hub even when
> downstream devices have remote wakeup enabled.
>=20
> [Severity: Medium]
> Should the i2c-bus compatible check in onboard_dev_probe() also match
> usb424,2734 and usb424,5734?
>=20
> In drivers/usb/misc/onboard_usb_dev.c, onboard_dev_probe() only calls
> onboard_dev_5744_i2c_init() and sets always_powered_in_suspend for
> usb424,2744 and usb424,5744.  On USB5734 boards using SMBus
> configuration via i2c-bus, initialization is silently skipped and the
> hub never receives the USB attach command to enumerate.

All 3 findings are addressed in the other two patches in v2.

Bets regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


