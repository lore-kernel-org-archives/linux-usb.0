Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450933;
	b=Lx0Y003A6VQUBdAwAZFoVLHx3LTmb6KQ3e4iFGHRpnMFUAfPB29xi54nnJYz7ravh9/n
	 6b13jsd/Rk8vqCmFvkER/lg2k6m33thFT3lyEQ+bmzpJqzDUSunPEnC5CEB/1lFMu9rDY
	 1p7QxjGPejIlzSv3C9JECWmOrYXnQr5aPfuEQ/q4WJHtGSqB+IxuucCy0VBvGUAXf3tHV
	 82ZzUTdS7zqaF5a0XlBUjBrK7Bf6LB1XRsnKV0XagmrS83bhVWMpfTpsTj5CqhOunmVmJ
	 u7qYEKlLUj8LI1I7DL+iWTPs7PM8SdfofbLubFX1M6O4EXs9Glg9d91oWwvSFeHYOwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450933;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=L0ELXZGXZKx8fgc/DPNUvt0qnSg5V4gvdI/GMyYQb+I=;
	b=pcizMByJsIc/E6FzdJdvI7cXoVEs6vfGQtUGt2QuCY1pzSVbn2XdWSCY15kC8z/8xf6E
	 Pc+WPycQ90ezDtMWXJy1dBFqf035Wo+xrqka7Y9X0pXTnKMQZ1vTxUi1+jj0xJJUEpoUX
	 QiBaX7FYjo4pdD72SsEqvYZk3JDXyWCoJHEIRN2qVXLkcH+8t3bmeX8eZS5NcmfhXpaZV
	 nbDnrpj+4HC1iPN/Gux9XijqFL+MdR07YJHabirJj293Xef72bm6ACpacPGOLJJgXlaEB
	 /q+hLJc8cLZ51fK3b2CRJmXLrF+Bl+yZ5pI9ZSowGAtB4UCQXlSN4o/2620qIEYvAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HwPvKXOD;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E04F606A321
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 19:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E04F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HwPvKXOD
DKIM2-Signature:  i=1; m=1; t=1797450930;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:Jz/JRhbUChL8wWVKrop7WP8X84XH
   Hl0Ma1m5QZpr/YP/nA1l9ZgRomwbFKoi2JuE+j163KBH/tJrOQ6Z+6mHOs1GHBwUsrwWC23VkYl
   3aYal3j9gnozky+E31BRnTifHGME1tD7Qt6W7YS22vDXtW1lDpW5y7+lEBrIopwtRMJmLQoCnTQ
   pMicpZKk9Pfsf9sshj79HjHl0CvP6DDZa96OYyuOvmk7mxB/CLRsjivrVHYWnneBLm0yos39g/N
   egtNOzCjNlvLVftcizMZgeTkGe/4kDtirfCZ2v17y/EHPkqVgM5D7rUX7vPvqc1+bBXDmn4UZ4Y
   U9kume4zxj50Pw==;
Message-Instance:  m=1;
 h=sha256:
   FqBjH/lsh1XtWOVm/GFpTj4i2bUVe9Vn+Brkr+PBsJk=:
   4Djo36A48tri6wkw+d4Q8g1/Qz0v3dL09U1CSzaJuEM=,
  sha512:
   UuroSm6KDDhIpvA2lhqfiGOVA37zJdnBBblAyv+X4Ds9LbJ4J6X6KCUVE9pKoxhKmLKs+6cfEFN9HTtO0KXLkA==:
   n0L5naXKrE/rDeySBjaOvPEC2It3gqddtIyAqMR+SNcLEeYTs+0y9uedvjN6EnY2GdzOxtS536TcxutaSdIwXA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797450905; x=1798055705; i=aloebbert@gmx.de;
	bh=L0ELXZGXZKx8fgc/DPNUvt0qnSg5V4gvdI/GMyYQb+I=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=HwPvKXODE1oEPt9cNGACEBevKZ/LIG+1MJlmQQ4glESfdm0O6vOzUa2BQYTblhDI
	 l2bxXpA1AvbuZRJRRU1dL9gut3cJ15p3gyGHdgAgl7XU85fsIgfZfMAGYw6+UMvN0
	 02S/kUsdNdqRNNWPTJMhXevRycNreDA4L4s3i6981SPntvpSX+tOMbQfABvopvV3L
	 N9RercDhxdyuTUfkFrsEcVBpgJVwJP9Vtj7NK20e9wMDYmbbFBMyOvVncMxYv+A2F
	 cwMdF6IyZew1DTouhvgbxg0eoIu3nXRbiSWh53TQP5pqqQlf4smGQgk/KOtIiHNo4
	 NeKPdqmViNY7KTCk2Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MfpOd-1yJrbl3efZ-00eELK; Wed, 16
 Dec 2026 20:55:04 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>,
 Yd =?UTF-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>,
 Chloe =?UTF-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
 Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Wed, 16 Dec 2026 20:55:00 +0100
Message-ID: <SV9fj86LTiKH2z8IN0rY0g@gmx.de>
In-Reply-To: <20261216121653.GM210128@black.igk.intel.com>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <beLuSUxrTM60pV6wBPEjcQ@gmx.de> <20261216121653.GM210128@black.igk.intel.com>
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
X-Provags-ID: V03:K1:QG0bm4IXeGv4DBCSNdLIGguBuS2Wd1tAdSJbp7AXsnqmVTQ3Tqi
 aEQuSztILw5Ihk6T3T2y67rxZrUHqoYlpiaX548ZH7iRtwUASnWGZXcf9lm5gA7RIzq/f1J
 ZIisTx0X/HkcSOQ5Yy5f11HRtRqQHR3OilPFO7u+hXcEGN9ATPOELTZYEwgumLYyRtYhNYK
 BE47RBoX5AoKOiwREapmQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WNk18U6EZFQ=;NNL/yV5yqKkqK/cj4oYHyDI03X3
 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

Hi,

On Wednesday, 16 December 2026 13:16:53 CET Mika Westerberg wrote:
> Hi,
>=20
> On Mon, Dec 14, 2026 at 06:29:46PM +0100, Achim L=C3=B6bbert wrote:
> > Hi Yd, Mika,
> >=20
> > On Friday, 11 December 2026 10:19:23 CET Yd Tseng(=E6=9B=BE=E8=A3=95=E9=
=81=94) wrote:
> > > On Friday, 11 December 2026 08:55:19 CET Mika Westerberg wrote:
> > > > On Fri, Dec 11, 2026 at 07:33:12AM +0000, Yd Tseng(=E6=9B=BE=E8=A3=
=95=E9=81=94) wrote:
> > > >=20
> > > > ASMedia periodically releases formal ASM4242 firmware, along with a
> > > > firmware update tool, to OEM customers based on their feedback. Once
> > > > validated by the OEM, the firmware is distributed to end users thro=
ugh
> > > > the OEM's own channels.
> > >=20
> > > Okay thanks for confirming. Can you also confirm that the DP IN plug
> > > event
> > > issue when host router is enumerated, is resolved in the recent
> > > firmwares
> > > available to OEMS?
> > >=20
> > > (I'm hoping we don't need to add any quirk code to the kernel)
> > > Hi Mika,
> > >=20
> > > Yes, I confirmed that this issue is resolved in firmware version
> > > 20260520 and later versions, a driver patch is not required.
> >=20
> > Many thanks to Mika for reaching out to ASMedia and Yd for the
> > confirmation! Good to know that this issue is resolved since firmware
> > version 20260520.
> >=20
> > Unfortunately, not all OEMs always distribute this firmware to end user=
s.
> > To my understanding the firmware is tailored to each OEM and maybe even=
 to
> > each of their hardware models. Taking the firmware from another OEM is
> > not an option and might brick the board, or at least the ASM4242 USB4
> > fabric, correct?
> >=20
> > In my case (Gigabyte X870 AORUS ELITE WIFI7, BIOS F13), there is no
> > ASM4242
> > firmware update on the OEMs supporting web site. Instead, there is a hi=
nt:
> >=20
> > "Due to different Linux support condition provided by chipset vendors,
> > please download Linux driver from chipset vendors' website or 3rd party
> > website."
> >=20
> > I contact the OEM and also noticed that Gigabyte has a vendor account on
> > LVFS (Linux Vendor Firmware Service),  but with no relevant updates till
> > now.
> >=20
> > I agree with Mika that the best solution would be the ASM4242 firmware
> > update, if available, instead of adding quirks code to the kernel. Any
> > advice would be greatly appreciated.
>=20
> Did you get any reply from Gigabyte? Sometimes these take some time to la=
nd
> to the OEM firmware bundles.

I opened a ticket in their eSupport system, because I have no direct contac=
t.=20
I gave my system details, described the problem and that ASMedia confirmed =
it=20
is already fixed  in firmware version >=3D20260520. Finally I asked if ther=
e are=20
any plans to provide a validated ASM4242 firmware update for their board.

No reply yet because I just sent it this morning CET time. Sorry but I was =
too=20
busy and might even be more soon as the year rushes to it's end.



