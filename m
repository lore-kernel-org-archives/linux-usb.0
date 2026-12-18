Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582652;
	b=tV1nqTK228auWcoT5OL/J648PtbnjDqOcIiCXGKy1sKxwimfimymxiPbi0SanQJ7S/gX
	 Titp+/6hdPVwolu89nhncCu89/g3eJoVwAQZyAvbF2yjTHuOGwIgfLtCZKj7cWAypV4sx
	 kO1S4Q+MOUFkqeiG/kVzxwR6RP0rZZUZEODMEcRLP5Cb/9VoB9paj1XVyLozTINLRupjE
	 QbCWlcd9/MznipO6ZVrT8C+IDaMRmBoyjExSGXgFDWLSGm2HCPUgqu+eZMRQpGOiVgi7r
	 8Zd4vgMeBQjt6gM5/y2gFwsSSqIbNju1+QN9JmX+RRhaMG8FAnYlUWLkrPotXN0ZhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582652;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=KQjHVE6Vyqr2UVG2uj3vGF++qYxTlnLoTlmgvwgRuUI=;
	b=zB0dRRsR4P+50AF27LcuzNZEJyl4T3XooT8oTR8kJGXtGGJy6i6qhAignz70Bj+0Ey0T
	 ME1PFZs3w5F2x22ql6Pey01IfHcDtyvjcEaHt4jaRBofkaem1Qo9k0IjN5TYNZXt5Yoj+
	 iqopeRktc/6JnnYeSRqRsxOzJbgQ/pIm0jskypCZ7glLVvDvvAdo2LVvDEup1SBsDH9WM
	 eKBPmw9hm8tz5Z2LxGvAOm1Rw/IPpwtVNfHMOOWHfbDbDH7E5V4CJyYl9+8OO9iF7dgps
	 RPqysJXq5CPQjIEPmm8CcBWYPjwD3FVtS5GBDEWGoJLfcz3tXwturyDIIXFI0mquMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=eQxyw46z;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94283606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94283606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=eQxyw46z
DKIM2-Signature:  i=1; m=1; t=1797582649;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:sQU408SPlbtBjdzaKzO8MVdUSHUp
   42Ud1CSJv5aBy1C+1qC88BN0AZrfn+optug1cmRDBcw5zCNCNNew92X55KOII9IiPeh7X5eMsiG
   RFwUuo29r7c5ccIVHHnRTEY97/m9zelZwY1xzP4IPtMWB63c80dPHNJkXvbRnHR++TK2CmYnzIt
   tD5L6sBPeFFgaHCrfW6B0aAcq0Ya4clGmXJ9DsJKWINpYsxd8jXe/akQ8/x/ezyxvPXvavTNgkq
   a6b7MRYA5naBHHgVo4UxIdYc2mWmgtW8L2cX8ONUCydpWXCSF8ePsV+E02SeXJMKHyK4BGm8dsb
   dfjXJyft7hS5EA==;
Message-Instance:  m=1;
 h=sha256:
   yYhHyHxD+ydgnN9qqkcEU/3Gy1do5jy2S5fUF1mNkFY=:
   KQjHVE6Vyqr2UVG2uj3vGF++qYxTlnLoTlmgvwgRuUI=,
  sha512:
   FdV+hSkCg6Jw19aiqeJtmW/KVM7LkC+W742SWCNdJYAzx0nY2JTeRSck06t9rSduXO+Vc4Sd0xehKqzjei81ww==:
   k6nCs7bwuJvk0Vyhr0lEXPzkzy7kZSN5ht0kuaQTDXIIjVI8xMQLuKoNTPqGMwA7EQ4ZZyU9nuO4YxxmVOp1GA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797582625; x=1798187425; i=aloebbert@gmx.de;
	bh=KQjHVE6Vyqr2UVG2uj3vGF++qYxTlnLoTlmgvwgRuUI=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=eQxyw46zRjJ1UmJdy7uBHRBZIh6sYfWOyXUnF5q4SE/4dlWHgTf7GPfh4UKEJfU/
	 EB36tGevQOYkTLTDamz2JFCd5ENLZlKIjlDh+WmQLMuPsWcYrZnuFgowkrpeTvCGZ
	 TnBYeLc9uX1cF/ca1naE+UOK+Y8AewMUV0LNE0FU+vtzs4DcJIQf9ugz6lgidPaLd
	 R4gxcWTOL61DV95qvEEnDLtxWFJkw72NB7FVXiKNycW0DF8uASYsaxD3UO7iYKP+g
	 seevt0ebZJlWTBTGJyISpMygF0OBmTTGTYhQJSRVY/Mjo4JJwmOMjgNlOcf7jIe4o
	 hNGnC6OIgPd/kQiLLQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MTRR0-1xoFw51DgK-00SW4B; Fri, 18
 Dec 2026 09:30:25 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Yd =?UTF-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
Cc: Mika Westerberg <westeri@kernel.org>,
 Chloe =?UTF-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
 Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Fri, 18 Dec 2026 09:30:17 +0100
Message-ID: <bgf09VeKRhW39pHtrj41rA@gmx.de>
In-Reply-To: <34bebbdfbf2844b8bcefd302755d8521@asmedia.com.tw>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <SV9fj86LTiKH2z8IN0rY0g@gmx.de>
 <34bebbdfbf2844b8bcefd302755d8521@asmedia.com.tw>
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
X-Provags-ID: V03:K1:4hEvYZ7T+d/UkFl+3jsShlM29+C507zF9fqV2pFwiSYZiXFsDky
 xtiK57KHVHTb2uA2sp4BnT4miJzaM8cNWQakt/gAjD94GGc89VfjWyFPsFheRt4623McQdk
 zzzPXZTpTuPae8smZA84G2BafgPM6r3GRzy9AV8sUDSC8En629Kvb0ek9lWHACxQarUScNC
 7VhJvu5CaPMrKECWjYOXA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+LDKTRk9y7c=;aEIdboabs+o88z6RlmecyXeCSgZ
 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
 ==

Hi YD,

On Friday, 18 December 2026 03:58:33 CET Yd Tseng(=E6=9B=BE=E8=A3=95=E9=81=
=94) wrote:
> Hi Achim,
>=20
> We have notified Gigabyte regarding this issue.
>=20
> Thank you,
> YD

That will certainly help Ticket ID: 2101763-1.

Many thanks,
Achim


