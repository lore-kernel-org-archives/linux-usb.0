Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372449;
	b=N7jKYdc/8518yB5u6UqhQ6dHz4kFiSO6DpUK9LzD29bbQVDAC2SJrl9mv3cWYi9WzvFW
	 RSX5WYM2UWscCBxOyUeKAgT+gW8Bjb4VCGlSg4ZYq6ZVCAdlk8J27AYr3nEy+212PASAH
	 bd7PyDcHSSbOPr9/w048yglU6tCvYAwBtHG/vdrAFEXiGqzFpBZt7F3rKXT7ZIpt3x7h1
	 Yk4qhDgRsemdjE5wV17bv6QdENZtxaueYCZK7Xp7e/lMl7V6MGJ1qJq57KJwhvvr+f4Pq
	 jEh+/Olh00nQANa2VY/e2h167b5omyQDXTPNg2Yue++bofXUArhXewC4KaMq6TU+qCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=igKchjO8a2iXb1rq6smp5X+m7naX9WJ8qZGnfuh9nLA=;
	b=C8D2xVRqBVwcE7oyL4k2LVRkRxTNE8Y0AHe0kIjLhUcA7Zb/kg9OsKMmhU1xVqRnSDOu
	 xlPwD7uFSJ1sqxBfkmUB0evOJM315/jY7YZZeVHWCVjy02xI13OMH7B9eBRO4SypWX0Fg
	 R+tWzigiWHQunYbnl2c/J8Mgp9qt8pMmwtYe4CM/97pJDlAKzb5bxj9Fm6fezfswbLuYd
	 TNKORHrq2ofNbUtsjNficGs9lCYS1IKO2Q/LgotGq1AahrpRSVzGxE03lccJSz964MoWs
	 XZsNnwKgfU4rEf68sRNhucpj85BCc1P6kU9XumcrE81WviiQjKmSP50VLnv8SfSzBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=BAIQzmC4;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177FD606A31D;
	Tue, 15 Dec 2026 22:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=BAIQzmC4
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 6d59b54fdd2f871f6b4e8512;
	Tue, 15 Dec 2026 23:06:58 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797372418; bh=igKchjO8a2iXb1rq6smp5X+m7naX9WJ8qZGnfuh9nLA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=BAIQzmC4l8kKWxvGXSPxY9M9gfbs+toaMrtsyign0DU5rB2p1Y3xsuS3cpltCnoG4
	 RoE5qGDUnu8IdCbHBwDDImazdWPRS2Q3Yb0LkqnwjiUBPLkkSzi3LEkVXa3ExqXwGw
	 xvDsZJkApGLpMIICakumNy/kLYfIsxqRBb6+OkARnz+Aa+Q+T10tS7HWMxXjHUmt0O
	 6G3Ij8UTMgi2Q1pyPxU99SybRucLhLvMmYzYUF5GBd6tD+5g7XYajLTozJvZXgor6/
	 snpGzXMe2hTtG/B/0bUUrHbr/mfq3KVU4E2vpcPo68/1JX0cz0Br4EZhIy5Ne7RsJU
	 IP3cV35/q2+9g==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-d844dc688-m555v (szn-email-smtpd/2.1.8) with ESMTPA
	id 086bfb11-fda5-420c-b6b3-a26076f31719;
	Tue, 15 Dec 2026 23:06:53 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Date: Tue, 15 Dec 2026 23:06:47 +0100
Message-ID: <20261215220647.61818-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <10be1bf6-46a1-4d78-8d2f-21cc3086b5e0@rowland.harvard.edu>
References: <10be1bf6-46a1-4d78-8d2f-21cc3086b5e0@rowland.harvard.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:55 PM -0500, Alan Stern wrote:
> Perhaps you could merge this into the newly added
> USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE flag.  After all, in both cases the
> effect is to make the host act more like Windows during enumeration.
>
> If you do handle it this way, it would be a good idea to rename the
> flag.  Something like USB_QUIRK_ENUMERATE_LIKE_WINDOWS maybe?

That's also a possibility, but there are a few things that make me
hesitant about it.

First, it wouldn't be fully like Windows: as I said in the cover
letter, Windows reads the device and configuration descriptors again
after the strings, still before SET_CONFIGURATION. Reading the strings
before the configuration descriptors is not something Windows does.

Second, USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE has already been released and
is documented as doing one specific thing. Changing what an established
quirk does, rather than adding a new one, feels wrong, even if I don't
think it's very likely to break anything. The two quirks also seem to
address different checks: my controller does not need
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE to switch into Xbox 360 mode, and as
far as I can tell from their commit messages, the devices that use that
quirk only need the request size.

Lastly, if another device turns up that needs the extra reads before
SET_CONFIGURATION, it would put us in this position again. Separate
flags can simply be combined where needed, as for 2563:0575 in this
series.

That said, if you still prefer a single flag, I can do that in v2,
together with the change Sashiko proposed.

Tomáš
