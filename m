Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.78.192.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588795;
	b=5YIZSb1raHGL7OfTL6J//oATK5NsuZiORuUAFa641bfOniE0ow5kivrtjNBhLCesRcGr
	 u9QyLb68fq+sbW0IyUMZzgPz3T+9V55uhZrhzuTB1XLg+P7CtLKSX8ehAK8YW+YRIkbgo
	 8SLJiySt27cvR1t5IDy7cEJmQTlZ+HOt3Y2MTTdq0h2n+z+oXtlBqml8bPlXlqjAX5Bbp
	 wdhd55NJZpk/oYAxhnN8R+zF1kgWyg3vv/ScSpwJG7f32ThGi1TguMa5cCp7mIt/tLuwa
	 fKmrcMfnSbukz3nVSsDnEmDpOJG5ww1zQG4fIIUpahqQWapDO8Dka54Bx2k0LgLrCUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588795;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:In-Reply-To:
	 Content-Type:References:Date:Cc:To:MIME-Version:Message-ID:Subject:
	 User-Agent:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=3cWZXgefOVu6SBt2uDkY9jan6WM3AF6mM2OOxsSOZgM=;
	b=181yGAMGnY7E7rr2Q/qYmZQ+dz3PvxSO1iNzZeSMe7hcCl11AWeuUe7W8sS1/T1brhNV
	 5HWc0qrHqKyPX4pQe21RkKtvkz7IvIUJhX3lzMXdvAZDZuu/JZB6Br+24JAOVm9bpJRzS
	 iQRxm/zxaYiFdyoGRZpqg0qwCl9QsGunEGkITLYXArFn8JjBGdnVc69bU3b/J3ZjIXB2I
	 o8VQVYsC0EPOp8Jver/oBcsiyerz1y4c9Xr39CZbuNxb1qQ4kaUaWK2EVE/BN6i7BdqJw
	 QDhNQXoNGYyP6u2F61nxKjh5pgOlmgonay1lW4IE8TcOvTbgHKUO33qzAZ1ufIU8FQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=queercoded.lgbt;
	spf=pass smtp.mailfrom=queercoded.lgbt;
	dkim=pass header.d=queercoded.lgbt header.i=@queercoded.lgbt header.a=rsa-sha256 header.s=dkim header.b=R6RH7xHi;
	arc=none smtp.remote-ip=5.78.192.140
Received: from mail.queercoded.lgbt (mail.queercoded.lgbt [5.78.192.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF61606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=queercoded.lgbt
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queercoded.lgbt
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=queercoded.lgbt header.i=@queercoded.lgbt header.a=rsa-sha256 header.s=dkim header.b=R6RH7xHi
Received: from mail.queercoded.lgbt (unknown [100.65.40.31])
	by mail.queercoded.lgbt (Postfix) with ESMTP id 5BAA11F537;
	Fri, 18 Dec 2026 10:13:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPA id 7B41C1CC36;
	Fri, 18 Dec 2026 04:13:13 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queercoded.lgbt;
	s=dkim; t=1797588793;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3cWZXgefOVu6SBt2uDkY9jan6WM3AF6mM2OOxsSOZgM=;
	b=R6RH7xHiQ2YvoUn4muakzw4z81X5Hz3ygfuswfkO02w7nOrB9qd7pCFneOv6uYvhQupDNx
	wTWv2kGl7onVeOrrXJ5L4+WPu2y1HG3XD6JsUFKAB4WhE2kNX5puZ2KY5PVCpuhH7Tr7TD
	f0wQ83V6gVHcwekYUgIe1qdAM2WbJPgmop7azQFnoTxQPbdk0i09rMlAbflQSCTDzFiQHD
	1mYeg5ILb7Y2T8hYc4q7qHxg73dN1PcAtpt5VHUb8AScFYNAkMuQvmxIaY18pW53MB5qJd
	vN/lWT0b7Smy3xL4g8IIwT7XkiEXNpcrQ2dPS58zXaELnXWysWP5A04s+EAUsg==
From: "Kassie" <kassie@queercoded.lgbt>
In-Reply-To: <sashiko-outbox-277186@kernel.org>
Content-Type: text/plain; charset="utf-8"
References: <20261218092512.13167-1-kassie@queercoded.lgbt> <sashiko-outbox-277186@kernel.org>
Date: Fri, 18 Dec 2026 04:13:13 -0600
Cc: linux-usb@vger.kernel.org
To: sashiko-reviews@lists.linux.dev
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <0295726a-8d83-d101-52cd-09c4fd46739e@queercoded.lgbt>
Subject: =?utf-8?q?Re=3A?= [RFC PATCH] =?utf-8?q?usb-storage=3A?= Fix MODE SENSE 
 response truncation on TEAC UF000x
User-Agent: SOGoMail 5.12.13
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None

Additional hardware testing has been performed to investigate this
potential regression.

Both the original and modified drivers correctly detect writable and
write-protected media. The write-protection bit in byte 3 of the MODE
SENSE header correctly changes between 0x00 and 0x80, including when
requesting 192 bytes for page 0x3f.

The kernel's reported read-only state also correctly reflects the
physical write-protection state following device enumeration.

Both drivers report identical cache configurations ("write through")
and identical detected media capacities.

Further investigation using libusb, with the kernel driver detached,
reproduced the malformed 72-byte responses for pages 0x45 and 0x3f
byte-for-byte. The device also returned successful CBI completion
status for these requests.

This demonstrates that the malformed responses originate independently
of the USB storage driver's allocation-length modification.

The malformed response issue was already identified during development
and noted in the original RFC. I intend to investigate it separately
rather than expand the scope of this patch to address a distinct
device-side issue, consistent with the kernel's patch submission
guidelines.

No write-protection or cache-detection regression has been observed
on the tested hardware.

On Friday, December 18, 2026 03:34 CST, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] usb-storage: 192-byte MODE=5FSENSE=5F10 page 0x3F exposed =
to
>   firmware bug
> - [Low] usb-storage: hardcoded VID/PID check in usb=5Fstor=5Fufi=5Fco=
mmand()
> --
>=20
> commit 1da5a5add3f826e0bf42fe1aa1c9be2675ba0d0f
> Author: Kassie Frisk <kassie@queercoded.lgbt>
>=20
> usb-storage: Fix MODE SENSE response truncation on TEAC UF000x
>=20
> This patch updates usb=5Fstor=5Fufi=5Fcommand() to stop clamping MODE=
=5FSENSE=5F10
> allocation lengths to 8 bytes for the TEAC UF000x floppy drive
> (0644:0000, revision 0200), clamping only lengths above 255 bytes to
> 0xff instead.
>=20
> > diff --git a/drivers/usb/storage/protocol.c b/drivers/usb/storage/p=
rotocol.c
> > index 0cff54ad90faf..b9182d50fd87c 100644
> > --- a/drivers/usb/storage/protocol.c
> > +++ b/drivers/usb/storage/protocol.c
>=20
> [ ... ]
>=20
> > @@ -85,10 +87,24 @@ void usb=5Fstor=5Fufi=5Fcommand(struct scsi=5Fc=
mnd *srb, struct us=5Fdata *us)
> >  		srb->cmnd[4] =3D 36;
> >  		break;
> > =20
> > -		/* again, for MODE=5FSENSE=5F10, we get the minimum (8) */
> > +		/* Handle MODE SENSE allocation length compatibility. */
> >  	case MODE=5FSENSE=5F10:
> > -		srb->cmnd[7] =3D 0;
> > -		srb->cmnd[8] =3D 8;
> > +		if (le16=5Fto=5Fcpu(us->pusb=5Fdev->descriptor.idVendor) =3D=3D =
0x0644 &&
> > +		    le16=5Fto=5Fcpu(us->pusb=5Fdev->descriptor.idProduct) =3D=3D=
 0x0000 &&
> > +		    le16=5Fto=5Fcpu(us->pusb=5Fdev->descriptor.bcdDevice) =3D=3D=
 0x0200) {
>=20
> [Severity: Low]
> Should this device match live in unusual=5Fdevs.h rather than being
> hardcoded in usb=5Fstor=5Fufi=5Fcommand()?
>=20
> drivers/usb/storage/protocol.c is a generic protocol translation laye=
r,
> and per-device quirks in usb-storage are matched at probe time throug=
h
> unusual=5Fdevs.h (for example via an initFunction that installs a cus=
tom
> us->proto=5Fhandler) rather than checking USB descriptors on every co=
mmand.
>=20
> Matching only bcdDevice 0x0200 also leaves other revisions of this TE=
AC
> 0644:0000 drive, such as the 0x0100 entry already in unusual=5Fdevs.h=
,
> still truncating MODE=5FSENSE=5F10 responses to 8 bytes.
>=20
> > +			/*
> > +			 * TEAC UF000x ignores the upper byte of
> > +			 * the MODE SENSE allocation length.
> > +			 */
> > +			if (srb->cmnd[7]) {
> > +				srb->cmnd[7] =3D 0;
> > +				srb->cmnd[8] =3D 0xff;
> > +			}
>=20
> [Severity: Medium]
> Can letting 192-byte MODE=5FSENSE=5F10 requests for page 0x3f through=
 break
> write-protect detection during sd=5Frevalidate=5Fdisk()?
>=20
> slave=5Fconfigure() sets use=5F192=5Fbytes=5Ffor=5F3f for UFI disks a=
nd leaves
> skip=5Fms=5Fpage=5F3f unset without US=5FFL=5FNO=5FWP=5FDETECT.  sd=5F=
revalidate=5Fdisk()
> then calls sd=5Fread=5Fwrite=5Fprotect=5Fflag() and sd=5Fread=5Fcache=
=5Ftype() with
> 192-byte page 0x3f requests (cmnd[7] =3D=3D 0, cmnd[8] =3D=3D 192).
>=20
> Previously those were clamped to the 8-byte header, so the page 0x3f
> body was never requested.  Now the full request hits the drive's
> unaddressed page 0x3f firmware anomaly, which can make
> sd=5Fread=5Fwrite=5Fprotect=5Fflag() treat a write-protected floppy a=
s writable.
>=20
> Keeping page 0x3f clamped to 8 bytes would avoid that regression unle=
ss
> write-protect detection is verified with write-protected media.
>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2026121809251=
2.13167-1-kassie@queercoded.lgbt?part=3D1

