Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246376;
	b=P+rrtqDAXgRcr7WznYc0Riz2UihxBXZLgFqvLkIMDzIyIbKFpoBxhy2dQEfdpqTegJni
	 P+TUWuwd2TI+h0m5aKpXXz4iiOW81RTkz59LNJm3Y5EFPs8Au0rAxwzWe0N5wZbsvvGRQ
	 9gDC4OfQRwZn45FBgLvFcuOdHowXPcb/lagcKxD79+CK411x+7z89ZeBTuDIJ+ZiPwJtN
	 M24W7KdgHQYZQo43ewdEPLrjb+eWUUEh2tEpF8XtEnYjqEfdH6SJxoRvqvVDoHwlQhfi5
	 Uu7IwRTnG4j1vXxHqQeSIomldSl2/Wm6uawV/pUJV2iuD4pivG1ldXlgHX07iB4fO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=H7d2h/qdx/fLI91Yc9WTIipZV0PpI4YFRIWvU3BXOWk=;
	b=Kj4nXVptHMnjrU8sSeDcvU+MFTt0VjQzpSxqnh3265OKhPBN0zYRypADLlA098HRxNl5
	 hnQ/xrSVFjQLw81knPWQV0LXUxtFH+gM8gBJIepSyjjGKJNkBMb++eaA3auY2qPoE3Kkq
	 fiG4u2SOdT3ca5PDAnZnAPqs24rA0xqqT6phrMZVGCNvESIpBWQ8orMUePxOu9CQN2kL6
	 EOuZYVHHGqcy2Rjaep7S/SbriaVpbGL07LKUzgjEG6FtGAfpJXTTva7xYeA6kTJcgm8Q/
	 OgKAc45K5pSKDDDS2a9d6X62bVJiGvJz9boe6LXKIZgrRIiSukNC+Hd31X1OBENOnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWdb00D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4116B606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 21:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWdb00D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817121F000C1;
	Wed,  2 Dec 2026 21:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246375;
	bh=H7d2h/qdx/fLI91Yc9WTIipZV0PpI4YFRIWvU3BXOWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APWdb00DxHz8xB4mNP5eyQ5xZVH+3BZAI3FPcqVmq4D9MMkSYg2oi6mwjkkb8H/sh
	 jVLcdoRdd1MB0v+BxnlknkcGJafgkjKmN7Y6uE3K+5oBh0maqiVdkPC/sez8oLhbdA
	 2PcvwXY9zBmvLMT8xwwd1g7AVUOsmidqUMZKmRD4Zh3vwoTOXsSjZaaRqx2hG1+d/r
	 mB9w7Kz92J04VaK0Fv5DYWCxICRhKDx+4//DxZrEa2okkMRhNUX8PMoZhRa+Pmxq4C
	 MP47LN0Zox8mV3GOBgRls3yFv2pIPQorJK9DD/MRViCsPy60gAn9mTc7QGd3x3uFHZ
	 MAHsW/xOv8ToA==
Message-ID: <sashiko-outbox-246637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdc-wdm: fix double submission of URB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timo Joannin" <timo.joannin@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202210431.242596-1-timo.joannin@gmail.com>
References: <20261202210431.242596-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:19:35 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> Syzbot found a bug where "URB submitted while active".
> This is because service_outstanding_interrupt() doesn't check whether
> WDM_RESPONDING is already set and allows it to resubmit an already
> active URB triggering the warning.
>=20
> An earlier attempt to check responding in service_outstanding_interrupt()
> was reverted in commit 1607830dadee
> ("Revert "usb: cdc-wdm: close race between read and workqueue""),
> because wdm_int_callback() left WDM_RESPONDING stuck at 1 while
> the driver wasn't responding,
> and service_outstanding_interrupt() decremented desc->resp_count
> before checking the WDM_RESPONDING bit.
>=20
> In wdm_int_callback check the desc->resp_count before setting
> the WDM_RESPONDING bit so that when desc->resp_count >=3D 1,
> we leave WDM_RESPONDING unchanged.
> In service_outstanding_interrupt() bail if WDM_RESPONDING is set
> before decrementing desc->resp_count.
>=20
> Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Deb8f169da355a394fe04
> Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_R=
ESPONSE_AVAILABLE notifications")
> Signed-off-by: Timo Joannin <timo.joannin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210431.2425=
96-1-timo.joannin@gmail.com?part=3D1
