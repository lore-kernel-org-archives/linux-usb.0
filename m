Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645672;
	b=0Ww4yxfF8ck7J3WT1cfLQP2+91sCJo/hh+rhHr4rkazvvQm90MfEKEKSpyPI8OzR0hyB
	 dLiu0OaRpjdRelk5E5eMq4xIcXY8y41gJv3Wcjrrbq8tl7WTiZym4ijqsYc1+4WdvK/b1
	 HBD80KvzWPXsyQYucEqApjtmKOeuDq7vqfzf+3lWUBhmUXj2ufLSDem4TxmPVygKZpW/G
	 bUcqK8MHSMu/7sziQKgdNeM2PnqOhzf1fj7UgW+JMJnypcTwyNwDyXsxZM9InwS7GoZRV
	 VInvLe5EfVlWX5NiV9+ZyteDOZx72HNhPGAGoCTzMujvB5wpyQgaNMdRsYJK6+ICPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645672;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=NyaE7+fVCDljDz2cgbR9+0TF9rTNxbv+ZuqMtnBos90=;
	b=4L7gAF2dUHhmXtwkCQdi7lBw7kiMYfsi8MaCFh+wW/K3qjcR42oXcVaqBwW+N5oW+p9C
	 Z10nG0dUfEiTNvZBJ/TAXKde4fEg7rxc3cJw1WTeSJSRsYUuijxs0NaPJ94i4UjKTxcwr
	 TrlX618WGjQlIuFx2nHqhjiBxHySM4cVsxcx2LnUPYH6tJeVlCqoFuCMC7VQMeqh23JeI
	 DSc166u/yefQg0toSzvnPTHxAxJJE2pAG5ARvpBvlMv7SQH5i7lFD/V0e6HN6pG9Bs8hz
	 cb/jtieyH7N0mbiPlRHJY20/8OSJ9TJ9WjCGOsyD4UInFaoiy0PdTFpITBsa3qVZOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="D6BPy/6L";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B45606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=D6BPy/6L
DKIM2-Signature:  i=1; m=1; t=1796645669;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:l26ZlhwC4qCP+VJkf68sKtgWbt6D
   BmehcAXjG39jsGHnwdeii1k072WICUVISTyKzlJpo2uxzjl6mOwNQt52gsGUW4pNMrXe3JGkr/7
   xO6LMSZ32H90DEiL2r9I/a/tOIR0YpgcF2iLkkoJ86qlhLHZqz7iMvRwDf30SqRd3dI6mSzjGy+
   5EUukovBbTzYuul7pISRci6H4krhkp2UGPc4b8KrHDfs7IvT3jjkFGtVy85Els5IEJFaSzvplVv
   mBJ797MJYQQQVlQv0zs+lHnG0hucowvsYeIcv1IpsGTKApSk7YR1HZCVSm4f/4bJ1V8wxJ+jDVb
   GR3HBXuE9SynSw==;
Message-Instance:  m=1;
 h=sha256:
   dMH+peUPlN57j9hlz/8+KRrl3CizbCoZPyxoYAji7qE=:
   b8zW2AqnXQE1T2Oh27yW8j27gAKxPyG7r3m/7jMzD80=,
  sha512:
   xGXrDdatVcNtH7C97yH+D90CUAm/FopYBw95WTVUd5NCPxLkiLzv8+jiyID5BtwvEVf/LMJKlBh9Tn+XWnDzkg==:
   wQxuXNFvwdgUWixDHr0bjczHdXxjaqi2wt8GAaMjlc2nOmgzClwkuu2gJKEHfk2301eBll2hXAQc5OBrRoJI+w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796645638; x=1797250438; i=aloebbert@gmx.de;
	bh=NyaE7+fVCDljDz2cgbR9+0TF9rTNxbv+ZuqMtnBos90=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=D6BPy/6LTWJGwijhWPsAo7Nl6uWMx5ClUV6UoJT7Xo0JpQLZLQ1homoKcj4og1Lf
	 F8b0nuVD8kw46m3/B3ajWCcHhqNDKOJSkS4Gb9zVFdDY2vKYxAjbNfjvYW2sQyDow
	 wwmMvzTcGfYf+emYuprTzR+wiuMPiV/wg677S8KxQoxODK0u/YPPrdUeUrA9tvHOA
	 guscZ4htzrZTscQak+oMaSVtiMypoMbVdu6wkza6IpNQCTDfWa9fi/fZzKLB4gGDa
	 nwthjQMYDe87vegjFXz/FI2p3FPTlgC8oIKSKR0WyZPCVrTpn9Kq9+fCmdph/ZQQG
	 D0NAGvXl2P0LmGYpiQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MxlzC-1yNRpg0hLS-00utUJ; Mon, 07
 Dec 2026 13:13:58 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Jiayi Li <lijiayi@kylinos.cn>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Mon, 07 Dec 2026 13:13:53 +0100
Message-ID: <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
In-Reply-To: <20261207064938.GJ953667@black.igk.intel.com>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <7373b0e9-8d9a-4baf-88dc-48209fa54a82@kylinos.cn>
 <20261207064938.GJ953667@black.igk.intel.com>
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
X-Provags-ID: V03:K1:AE4Ih9scpjKRKHC9XDMLq83s29xYFi1tcxyhkJYOomb2Pj5OQoK
 kqF5/AtRMIzNPdYaqOiFOjegckVTCv7OLWqs5lFT70d6FA17WWdMSNrCWORRHJiDHkGCyNJ
 d6DhTHpeeGSPRav9ez0Tzd9nF/s32dwzOnwOPRD014z0UJ1S1YZFaIrQw58rJlI7r+UIKIT
 NPPFgLKGAcgnbtHCg33aQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:iQFpM2gXye0=;7NA9vLXoueZu+2umwKraD8d0O2h
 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
 4ehAtEdICH9ZNzQGjjkZo=

Hi Jiayi Li,

On Monday, 7. December 2026 07:49:38 CET Mika Westerberg wrote:
> Hi,
>=20
> On Mon, Dec 07, 2026 at 09:37:41AM +0800, Jiayi Li wrote:
> > Hi Srinath,
> >=20
> > =E5=9C=A8 2026/12/7 03:53, Srinath Janakiraman =E5=86=99=E9=81=93:
> > >   - USB4 host router: ASMedia ASM4242 [1b21:2425] at 0000:76:00.0,
> > >  =20
> > >     NVM 200011.250409, software connection manager
> >=20
> > Sorry I didn't post the fix in my original thread. On our board, the
> > display issue after S3 resume went away once the ASM4242 USB4 host
> > router firmware was updated from NVM 200012.250409 to 200012.250811.
> >=20
> > Since your board is running NVM 200011.250409, it might be worth
> > checking whether MSI has an ASM4242 firmware update for your model.
>=20
> Just noticed this, and I already forgot that we had the same issue already
> reported ;-) I'm adding Achim here as well and hoping there is a firmware
> update available to make the ASM work as other USB4 routers, and send the
> plug events.
>=20
> Then there is no need to change the kernel side.

Thanks for the info and Mika for CCing me.

I currently have an even older NVM 200011.240521 in an ASM4242 on a Gigabyt=
e=20
X870 AORUS ELITE WIFI7 ICE. Latest BIOS F13e as of Oct 2026 was updated, bu=
t I=20
am facing the same missing plug event after S3 resume issue which you=20
mentioned has been fixed because my NVM version is so old.

May I ask: how was the ASM4242 firmware update supplied in your case?
=2D was it part of a BIOS update?
=2D or was it part of a driver update? If so, for which component (chipset,=
 USB,=20
or anything else)?

Thanks and BR,
Achim



