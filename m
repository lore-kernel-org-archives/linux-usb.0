Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740031;
	b=fwfAhpbmhkatAuPPNozSScaGmK/33EBcrCa8pi4VvwSAl0O7c5djETUOb2wQXC6r+AF+
	 O2523p31/RJ+8uClrI/0mtdJ+JksZz2FwTPL+otIMVQRYSTcctJzObrNrLGsdOKQhoQFU
	 Z2C3JnlIhyVuoUFQL5BFYnvtz/feAMMiGdhcVzu3DmzHvpVG3wE2GPehkmbXwEGhZZLuz
	 UBy76es4OE6dZtE/h0Id9zs2yjlRh7Wf9kRbXDxmDTU96GvvbYh5rJhTJqeMQp0y6DPh6
	 bLOeFyqUMS3XvFhknmVEsH3SUhkDakVOUsYgFgWOX73yKGyvS+R6rL3OHeuRpouVdMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740031;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=O1/oMn7Nx/CEqqUYOokSCbsPacuRjmGuic3LLQqBu6Y=;
	b=x0q3X4pFZflNafIXfygKJphzFfjXqIp3wbKgTrLflPkcSziXKNdE7fQ4VbvxhQ6aqoMK
	 b53gKfpBUUeOkMsV2GXuKSUk4ZkGG8Is0WU3cx3ztTtgADDSNBVQnDvLM1FY47ICT/Fxq
	 wn33DBN6Lnjr3589PSWB6CfXv6bsNxuTC8Vyj/xvZvkOLQnMbhBJbvxnhiiIvtqngFNNL
	 ueaDMyJlSkSWzu78gOqCKPi9TlM2uRfsw3ReaKsYYo/yIpTtCPMGfCwpAqv7nWGEWqL+G
	 uXLAppKf06Z7z4n/UQqfi2xMLM0Ps1GtgJpYftQnpFHze6oR2i12cPgqsdX6tRPwsOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=XDHjf8uX;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ED6606A31D;
	Tue,  8 Dec 2026 14:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ED6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=XDHjf8uX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=O1/oMn7Nx/CEqqUYOokSCbsPacuRjmGuic3LLQqBu6Y=; b=XDHjf8uXi2d9OdNM5AJ+xDbO6P
	POz5D1cK5VyyMesCEyeIBrnXrpfhOG7JN4iG9tMdHldcEclIwJrKFwcrAxuERFuqZfSDItpx3Gdhq
	qZMgLQCPRj/WWhH2PVhmLFK+ahq9sMl7tQ0juYxMKXBpM0svl0A5Qco+v11HhI8xiZrceDBXvxbUy
	y0l/Vq3/x/BrgHgoNDayVI2fy7Mowd2G8QwJlkQBtiod2wElvzqEbJbz5uf6EvhY5hygH5w33gLKy
	gESY5NBuhznnLztDSG3AiXI29d4kRrRmGUyvi9RqYZRK90zibAk7cLhJcBzp7vUJBGM7kb1TSiHDU
	xhT25ovg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaw9s-0001sa-1Z;
	Tue, 08 Dec 2026 15:27:08 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaw9r-000NMe-3C;
	Tue, 08 Dec 2026 15:27:08 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Matthias Kaehlcke <mka@chromium.org>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Michal Simek <michal.simek@amd.com>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org
Subject:
 Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: add support for
 USB5734 hub
Date: Tue, 08 Dec 2026 15:27:06 +0100
Message-ID: <5135427.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <a5e2abd5-f63c-4d0a-a563-2a19b323f037@amd.com>
References:
 <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
 <a5e2abd5-f63c-4d0a-a563-2a19b323f037@amd.com>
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

Hi Michal,

Am Dienstag, 8. Dezember 2026, 11:55:19 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Michal Simek:
>=20
> On 12/8/26 10:18, Alexander Stein wrote:
> > From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> >=20
> > USB5734 has nearly the same features and interfaces. The main difference
> > is special Mode allowing to reverse the direction of the upstream and t=
he
> > first downstream port ("Flex Connect"). This feature is accessible at p=
ower
> > up time per hardware design or at runtime. Runtime support can be added=
 later
> > if needed.
> >=20
> > Add the USB5734 as compatible.
> >=20
> > Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> > Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> > ---
> >   Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.ya=
ml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> > index c68c04da33998..6991bf5c540fd 100644
> > --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> > +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> > @@ -4,7 +4,7 @@
> >   $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
> >   $schema: http://devicetree.org/meta-schemas/core.yaml#
> >  =20
> > -title: Microchip USB5744 4-port Hub Controller
> > +title: Microchip USB5744 / USB5734 4-port Hub Controller
> >  =20
> >   description:
> >     Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-S=
peed (HS),
>=20
> Don't you want to also update description here?

Thanks for the hint. Will do in v2.

Thanks and best regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


