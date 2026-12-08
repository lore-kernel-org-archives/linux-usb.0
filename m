Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721824;
	b=FZ4pxHDvDpXd8KWl1fhraSnSBZjM8jbO64KYIWVQpAL/AmauA0tNXk43XE6liykihscT
	 auLJeVKhQQKOpmJOOuuDUFNQJcHcTkZSEdQ5unhqChoiu+eIRZce5eFrQkG2pMRZGKH0t
	 HbcP+5Lo9XZmcjCUQe5a+hj4AFzQWyL3axP04hVVBYtHTamhDPhTds3UcdXSPzSUAVKf7
	 NFOtezQiMTy87LOf5M7pk7CbQw5sD8aoLLBFZwZtYrmhSBMaKf7pyHNRqtKM1EibfF9vP
	 zieH7Nt4KNjIrJohgOQMbjxp9BZeyxYGIjyado6lIljZdXOg30YLF8TvudF7LjMZKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=9T4PZzvQLum5Q92PVFthil6DdlKSr0qr3sbkDrubgFM=;
	b=I4XiQ/s4iFmhewMVomkbBVjBzAO+SG+tupxo5EldIdC1SOcA7OEZWt7JXBR0z5AZ7TPS
	 QAcAbg9vEhSjnU6bJSKPzY+hNaPok9beUjv3bXwYAkcpXorFW2L31sRBUf6CFlCBGjVDm
	 owxga47ss0lNeHnY3u/s8JRXJJQ3rTXYKveKegBMuiA8+VG46ZAFmbuayWkR4dauHySrA
	 Ry8x6tG4A1FDwH85BeT9JD97uRPHUPB9adYkM0mC3rPuh3VRWW/MhwSmjUVdDnMmT3d9l
	 89FARnLfRztRxwrYsI6Ai4pVwHTZKhOZnVvE3EFQ/WJfScxFyGTkDpNERMMJLmYRZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=efUiqVK4;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8CC606A31D;
	Tue,  8 Dec 2026 09:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=efUiqVK4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=9T4PZzvQLum5Q92PVFthil6DdlKSr0qr3sbkDrubgFM=; b=efUiqVK4O2BY0XYd+5YNjntqwL
	4M35BGDM5svYy8BomC885wa95mrdr7R6orCetACBfNdM4SPIUyD54CLnVO12pgp4DVY06/urNh1ST
	JnCL7lu0OpRBbuvQ1Coe3rHxMmS5mYSZHYgRKXfylhUGBkWtEhDQbr5/GX/3bYtjJMJlySMwi/A6+
	QraGlnQgUSDRN8R7zvHw+ZpkdfJBpC6ZCIwCntNWbihH3QgMtozFL/KLa/7JMTX6Q1bdMIVbsQSeT
	qpMKgzUGzHWAhL7Xd5YWx3w7tHBdXbyNZwYbsR0v0NiArVA0pWkA7RRvAqs+gf+GoDrwe9Y0QTb7B
	bTiQneBA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarQD-000Fph-2j;
	Tue, 08 Dec 2026 10:23:41 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarQD-00006P-1E;
	Tue, 08 Dec 2026 10:23:41 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Matthias Kaehlcke <mka@chromium.org>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org
Subject:
 Re: [PATCH v2 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744: increase
 reset-us time
Date: Tue, 08 Dec 2026 10:23:39 +0100
Message-ID: <7360969.DvuYhMxLoT@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <axfL6fn9Y61Rc42-@francesco-nb>
References:
 <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
 <axfL6fn9Y61Rc42-@francesco-nb>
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

Hi Francesco,

Am Dienstag, 8. Dezember 2026, 10:20:41 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Francesco Dolcini:
> Hello,
>=20
> On Tue, Dec 08, 2026 at 10:18:19AM +0100, Alexander Stein wrote:
> > From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> >=20
> > While there is no requirement for a delay between
> > power on and reset the reset pulse shall be at least 5 usec per RM
> > if handled after powering up. Increase the reset-us time to
> > 10 usec.
> >=20
> > The value is documented in the RM for both types:
> >=20
> > https://ww1.microchip.com/downloads/en/DeviceDoc/USB5744-Data-Sheet-DS0=
0001855G.pdf
> > Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING
> > https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductD=
ocuments/DataSheets/USB5734-Data-Sheet-DS00001854H.pdf
> > Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING
> >=20
> > Fixes: 6972b38ca052 ("usb: misc: onboard-hub: add support for Microchip=
 USB5744")
> >=20
>=20
> No empty line in-betweens the tags.

Thanks, will be changed in v3.

Best regards
Alexander

=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


