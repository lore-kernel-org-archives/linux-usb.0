Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438445;
	b=gr52wpdpWWQvENF1iYqK3Bbfq4LbqRTZT/RyClDtGgl98q63z3PH5RKzU4BspQxXZSS3
	 uShjAaL2JojPxWwk73QL9CNEG+t1BJ2yvLxHYIEv7eo3ONaXUYQ2etx+K4570AcicdydK
	 +Vf2MBZZdH56kXqE3kTTch1M/ebzU198K56sj4hdWLcIr+31bNQ2K4C1QrV8C0ZVYfdMI
	 twaNpy7s+RFNu5dDVJCvKVsTvt1KtSzGS1JWZQrhpYCR8miDfBRQpQ7n5tnSe+/0/jrxm
	 +15kKlBSLqkmQgB/bNJdQJAsDQC34/BnR6H3426O8QmJBRBHk5Hah4DdwZ4bjHRy1nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438445;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	b=1QX+8RT2CVQCkg7nv05wENgqX4n4CoinrQzIlJLJmchemBvQvG/p1lPeVj6RHAI3sgl9
	 giq/Wbsn59MT9CIDyvQzkNQqp7SrjmelrL07PgWMTKjqxgwdf6QqcwucUuNDQAjhCE84d
	 pkNgXwCX1KW8uF1bqQiAQ7qodemAknQlocPxkCBa5/QCMEE9bUdLLLaQXRWIP9MKVLMTM
	 8BMHot8MB9XPPq+MEyEgubWS3EBo9Uv1m/HDL9newgB4gN+fgE1j/bassIBOl6u3IYU/u
	 sOHPolaLAjdM5dt2VwHcYaaRFBAkXeHQ0ZuSUseXGQvrrisXW3b3GkOGL1Y80nAZgrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=R5QDngng;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
Received: from mail-200166.simplelogin.co (mail-200166.simplelogin.co [176.119.200.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC88606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC88606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=R5QDngng
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797438442;
	cv=none; b=wYjlP3VMcjhfsVV1ZAYLMzdLFADwRBhqH1TP8hS6jPw2JPZUjGYRwB8Rda+Ms85CbfAK/KMD1rEJJ+IJg9piF8VNZsjnGtmERS1IU8C2J2CTZ4GPLaDenKjv2bGgpbVgbvbRdtwuHdUZIt7tM2wQEska7QiCKO1PvHh9CLVQcFGw/OGeDRaJpKGab3XfRGmNuX+XkM1p1mh3FRrhuk72Xvrj6mYOEXQaYDWb3Onm4QEq+GDCJH/p4GluRu6yNrFEn2tyWvjHcvcN4Ly15d90dRUK2Qog/X5G0mxdVkswoYJ5/vDsPKs9WD8DRj0eRV9aBo5QHpw14MJ0g80IyMyx2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797438442; c=relaxed/simple;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=UxssQXWWcEeggbi7wQ8sowfAkVg5FCuSMi96WA8d/6mq1B8U9fENEq2IXbpQxWypT8MpfjJk0z4VyfhP+0pRWk6sFWcZB5MpSUp4z8mToTRSybnHb/79jZPipJvwLsSgbShzZQaQwPsczxN+Ap4aDq0aWI0exfyC0CaRAoRCq8Kue0VgV27XLQ65Or4HACrwAwItSuOT8cCatB3Yflcze5GAqSOZ0UtzczMTNMxv5woh94CHDkIDHBT/w7NfFravIc8VxjblqznIUc0JzW9SbLnXpC8RXYnrvOuFeYjilKQDZ9kKb6ORDEtDMWMnQIT/Gs0T4SY/gIgk37q8HWGqbA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797438442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=csr5Mu39YjjMo7mMwsbEme52MNhewTPJVQdUNctIPvU=;
	b=R5QDngngZCC+J0vjT1uo6yXRYtj4wE5/ttaVj7Q3sKFUvaY44atcD2pALKk6FXWEPlb4qP
	9TezOsjnnwgvOMu/unzJxcMO3H/lnVrE7HyKcO6/qXTdVbLMAwLKgkANfSAASfiviHNJoX
	kF4Na23YMOcB4gQz+NhGBYA3xdoF5mE=
Date: Wed, 16 Dec 2026 16:27:02 +0000
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS ASM2142
In-Reply-To: <20261122235325.3526f7bb.michal.pecio@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: hi@yasunobu.dev
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Ricardo Ribalda <ribalda@chromium.org>,linux-media@vger.kernel.org,Laurent
 Pinchart <laurent.pinchart@ideasonboard.com>,Hans de Goede
 <hansg@kernel.org>,Mauro Carvalho Chehab <mchehab@kernel.org>,Mathias Nyman
 <mathias.nyman@intel.com>,linux-usb@vger.kernel.org
Message-ID: <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
 <CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
 <20261119141956.2f320b1e.michal.pecio@gmail.com>
 <8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
 <20261122235325.3526f7bb.michal.pecio@gmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1866939858
X-SimpleLogin-Want-Signing: yes

Hi Michal,

Sorry, I replied off-list by mistake.
I'm resending with the original Cc list.

> Maybe it depends on burst size?

Yes, I saw stalls when a TD ended in a data TRB longer than one burst.
My StreamCam on the ASM2142 uses 3 KiB bursts on alt 7.
Splitting a 6 KiB TD as 4 + 2 KiB worked, but 2 + 4 KiB stalled.

Splitting off the last burst fixed the stall on next-20261215.
Event Data TRBs worked too.
Batching URB unlinks as you suggested also avoided the hang on stop.

Are you already working on an isochronous fix for the ASM3142?
If so, I'd be happy to test it here.
If not, would it help if I posted the last-burst split as an RFC?

Regards,
Yasunobu

