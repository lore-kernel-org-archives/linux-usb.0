Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768216;
	b=fz7iZeolUSezuNU3WGiW70x3S32HNB9sAG6mTXn+xHci7+PR0nzgYwdIzBUkR3ycOWLd
	 bSRh9N0FmSS5ehYRBU/lZs/MFC+fdJbixnyuHyesukE4ygAi7dTeiHWKHbp57M4kgNBRF
	 tIbkAOaNN1e3oCMHF0fVoUR5M1RipHKCsdT9vV7tflUhiccETyzXy7Be3lO+MD8jWQoZx
	 nnC7YHeL934fMcM7MOBawcSey3ekcgFyZ8imkkdxpj4vdjQqQfz4xQijvsfE+Bc6JECz2
	 875x7zxAn2WP2y+Tqu4S7a6FA/wwg9jdVIotDDktf9TGk7s7lqUh6sD/v5gOlKau3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768216;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=yy5gHbw2IMjKD71OZkpngS2VTnktIbpm5dkVkk+ApeY=;
	b=O0QMMALeTPCPzPStWtU/O3ecviVXq6In9Lda/brZcEu5VPMusV32yL2wzez7UfC26RrA
	 cgjsfOt0XGEEUJLgPkaxotIzXvAovNws3qMY/ewIxoaFV1hlFADXijXYikXutYxO6OtkM
	 vdIpt288b/4sMSf5DnqrgT0TE4xAtH/hzqNxfZW1Pc1br+ktFGLqsfceb0cLOkiK6is2Q
	 ajUSb9s+Ph6nZ8BULa0aGFAgns3WbQbbLhaUap7bOdHpaNCBCPTzOy//9ms7GAvpqyQqB
	 GXjUR0rG4Lumh3GgNtOaknvW30V26yvLud+AKLTP3dQwSiA+TQN7zChhV2qDHq4XfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DthgFxM+;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BBE606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DthgFxM+
DKIM2-Signature:  i=1; m=1; t=1796768213;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:IRFUXF+FkjW/J7r0onVtR8cINCli
   94yac0UHPGGRZelGJMfFKu48SwNEBZZqcBLhxbhR0N21xibdHTXvt40kTkfyZ3ubGqiP5m7zBup
   YkY8tr9P2P2oaaNZyDnCtLcjgYrv74fgq1mDkUTQRUZh74Ps/1BDbaTLiXFVZNMqYzTStb+KRPa
   J29SIgbMw81jXpRoCkLFKMOTeceF92GDL4kZ6GH4lMgqGu16fYu6oEa5a+JyKr+wE+TzY5RDaa1
   jET/JYcEQxD1eUYwEUpfnktKqfFUsk6myn4D8yYocv6Z8e5UFlAF7bzqia/6oJfrni+AHESN17O
   CSxNv9RCihN3DQ==;
Message-Instance:  m=1;
 h=sha256:
   za2sR6QFe67QroYmbhZ+E5lWKX3hHZhClrpqFTxDR4A=:
   yy5gHbw2IMjKD71OZkpngS2VTnktIbpm5dkVkk+ApeY=,
  sha512:
   /isL2C2gqh6F+Zsem+crnh/hvsD8qYigpP1JukRZlKWS1ftogjI2EOze5QHvTgi40m8TON/58cJIbjAQNfmfKw==:
   7731Bn7zKOsW8fITi/LfO8DDhkdzPYJ2gPvQp4Q8dlfGvvq+23sz/Pxj87c4uaZd1H7/YKTu/ac+IfhVXa1BWg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796768202; x=1797373002; i=aloebbert@gmx.de;
	bh=yy5gHbw2IMjKD71OZkpngS2VTnktIbpm5dkVkk+ApeY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=DthgFxM+Pe7TYh2mX1aq7aIOIMuPIpigaoIODZfH966IOwH1HCuSL9Uf2EPyD1tY
	 I7QU6jBB4a9gCJKYet7eT0SKNGxACJRn0Zq5lpASUXRJNppgLZohj78VeLdDUUvq0
	 ZBOB/B3kdQGFNZDx+DcJOLEpy9m1szoePQTY1iLJxM4Qsp0S64592/+u8F3qojEvY
	 gSixEz9H51odJECzNTUJspAR3GoILA8n5CZwlEa3u3dQLxNZiGXPgBugL9kGMdQXy
	 IHqz5aBK9g69YgqY4F9uIefExrsw5viTnhb+DovcIofw9cDs4ie2GEBN+/ZVMUb2r
	 jVv/B597XFiGWI2JDQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MrhQC-1yFfe2092K-00jEjt; Tue, 08
 Dec 2026 23:16:42 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Tue, 08 Dec 2026 23:16:38 +0100
Message-ID: <otU9uPY7Twu_JSFnCSiZxA@gmx.de>
In-Reply-To: <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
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
X-Provags-ID: V03:K1:Sk0OLHGdPmz7eINXUwiAgnQVjHFOFmhPf6i8vxrsZi5rKHcxitU
 AcLZIZnnn84RVWhSGFcwhIrVKFilE4vX1L4AmpAX9FaEWN0FmXE1QhR3qxBmMxseWJjgkE9
 fpOO26Z1mTjEK1xJmuQ1mLwibFtA9RVck3pnVPeZwXm3f4p/ePM3RqJn/TqtkTYMlrdmVHo
 yvIqqC7/faMKCyDiBO2ZA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:aW6ln+EcLbo=;2py9NbsU0k4alA8HPrqmM2Cjl3N
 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
 pY4=

Hi Srinath Janakiraman, Jiayi Li,

On Tuesday, 8 December 2026 03:09:53 CET Jiayi Li wrote:
> Hi,
>=20
> =E5=9C=A8 2026/12/7 20:13, Achim L=C3=B6bbert =E5=86=99=E9=81=93:
> > May I ask: how was the ASM4242 firmware update supplied in your case?
> > - was it part of a BIOS update?
> > - or was it part of a driver update? If so, for which component (chipse=
t,
> > USB, or anything else)?
>=20
> I checked with the OEM. They got the ASM4242 firmware from their
> distributor as a standalone image (NVM 200012.250811) and flashed it
> directly using a hardware programmer.
>=20
> Best regards,
> Jiayi

Sorry for joining your thread(s) without providing the link to mine
with the same problem on another, 3rd, different hardware platform:
https://lore.kernel.org/linux-usb/UCVQtIkrSxeOKGOgiChTpA@gmx.de/

Thanks for your detailed reports and analysis, which helped a lot.

Best regards,
Achim


