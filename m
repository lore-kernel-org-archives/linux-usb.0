Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742628;
	b=d+/4XRTnE3nMcIg6QiYb68uxpxM3NFmgSQxqObY7BcrO6fzgOFjT8Ins4WgRDnAzNt3m
	 YUwR1ygIk62sYiUf3dbd4VcRA2KwI/YmIrsJoJO8u5zsF6/fAqUBr5e892DccH/5/fOwk
	 7gAqI1dZJVMdNnFmoWwQFssRf353uSKLSQC+XSvCxc4ybVatFkxbVdGPqbFx1XPLNj9Mc
	 bXZQE+qbgkea8pjrL2bySKAdUdpHSR8DXLckV+MVhLE2QMD/XjA6jJAP35U2Cai6TN8sj
	 bZ5gmNCirb2SOMaXfQfwSSkn6/4mNzeGW7D9Bs2S5fFeNltW5FQt3alfA8KTbwo1FoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742628;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=g5aijC5BmC4bsF0ZqPIkCoXkAlZbOC9No2SRMX6oXqs=;
	b=VJ4Mom54INciirf2bp1UUAA/l//9sDdm/0LReUNb214cqqurF39w/lQeyqzVWPcC11ll
	 G2gkMNiBg8EuL5mYDWYWy/WgMdoUOb+/V3EYaZsb3R4Wm9Mjjhgo0f8OBF1MYVOCejESI
	 gLFxu1UdK6VPW5BqFHUkJTZl5ta7L7HxD1/hlbrL2mEYXp+CLoemv8jA6Kxaul7hxHKUX
	 s7fclsORsxQOjBaJCeZL2ipJpz1woSiQV6l/OFIVVbTrq56hv1dFQpSX3M9dLhfbj2EE1
	 5h+xDqvwyUPkS2Y5bgfOFI5Q9xHebJg4Gd+VamjLYtamH5nvygR1vPK62nQNTw21bOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=OIBlEQSS;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB72606A31D;
	Tue,  8 Dec 2026 15:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=OIBlEQSS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=g5aijC5BmC4bsF0ZqPIkCoXkAlZbOC9No2SRMX6oXqs=; b=OIBlEQSS9S57NS5ISFlNeqze6G
	HBo0gB43OXN5RQE9WMmKP6pYSjCjzyNae5mruOI7Z8Ee5SlR0XGEG55uk/uRjpN0ejnmm6g5AgPVx
	wTEYBl6b9wj7XK/xUc46illZCFOe0NJ9QV8+UNlojiS6x1uoW39AO+MO+Z0q5DTmMBSU5l50tbLZX
	UrXKt5TzMv12vn0PI7dwRtHqLsIv7MovbD34cZZIIF0BCjvlb5pksMIswEyjpYuUAhyIZF5kRkeyG
	aU8gHWZy7+GaEU7VuONZMafUIVtEBBQ9GEbPHPoElaiheDoDEvaeAbi2q2AcJBpmzNGMj9NU4Ra4j
	gitIkHlg==;
Received: from sslproxy04.your-server.de ([78.46.152.42])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xawpm-0009uG-1N;
	Tue, 08 Dec 2026 16:10:26 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy04.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xawpm-0005Ce-0Q;
	Tue, 08 Dec 2026 16:10:26 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject:
 Re: [PATCH v2 2/3] usb: misc: onboard_usb_dev: Add support for Microchip
 USB5734
Date: Tue, 08 Dec 2026 16:10:24 +0100
Message-ID: <7427184.31r3eYUQgx@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <sashiko-outbox-256079@kernel.org>
References:
 <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-3-alexander.stein@ew.tq-group.com>
 <sashiko-outbox-256079@kernel.org>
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

Am Dienstag, 8. Dezember 2026, 10:27:47 Mitteleurop=C3=A4ische Normalzeit s=
chrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] usb: onboard_usb_dev: missing USB5734 IDs in
>   onboard_dev_id_table
> - [High] usb: onboard_usb_dev: skipped SMBus init for USB5734 in
>   onboard_dev_probe()
> - [Medium] dt-bindings: usb: microchip,usb5744: microchip,usb5734
>   omitted from allOf
> --
>=20
> commit e5bfa8e23aae3bd2d135b061b0555c7b76138024
> Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> usb: misc: onboard_usb_dev: Add support for Microchip USB5734
>=20
> This commit adds the Microchip USB5734 USB 2.0 and USB 3.0 hub compatible
> strings to onboard_dev_match, reusing microchip_usb5744_data.
>=20
> > diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onbo=
ard_usb_dev.h
> > index ab99bf28649e0..e34a8955c8897 100644
> > --- a/drivers/usb/misc/onboard_usb_dev.h
> > +++ b/drivers/usb/misc/onboard_usb_dev.h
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
> [Severity: High]
> Should onboard_dev_id_table in drivers/usb/misc/onboard_usb_dev.c also li=
st
> USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2734) and
> USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5734)?
>=20
> onboard_dev_usbdev_driver sets both .id_table and .match, so
> usb_driver_applicable() requires an id_table match to bind.  Without those
> IDs, onboard_dev->udev_list stays empty and onboard_dev_suspend() powers =
off
> and resets the hub even when downstream devices have remote wakeup enable=
d.

Both IDs will be added in v2.

> [Severity: High]
> Does onboard_dev_probe() in drivers/usb/misc/onboard_usb_dev.c also need =
to
> match usb424,2734 and usb424,5734 when an i2c-bus phandle is present?
>=20
> onboard_dev_probe() currently checks only usb424,2744 and usb424,5744 bef=
ore
> calling onboard_dev_5744_i2c_init() and setting always_powered_in_suspend.
> On a USB5734 strapped for SMBus configuration, probe returns 0 without
> sending the SMBus attach command, leaving the hub unable to enumerate.

That's correct. The check for both IDs will be added in v2.

> [Severity: Medium]
> In commit "dt-bindings: usb: microchip,usb5744: add support for USB5734 h=
ub",
> does the allOf conditional in
> Documentation/devicetree/bindings/usb/microchip,usb5744.yaml also need to
> match microchip,usb5734?
>=20
> It currently matches only const: microchip,usb5744, so any I2C node with
> compatible =3D "microchip,usb5734" falls into the else branch referencing
> usb-device.yaml.  That schema requires the usbVID,PID pattern, which makes
> dtbs_check fail for microchip,usb5734 nodes.

That's already feedback in patch 1/3. The check will added in v2.

Best regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


