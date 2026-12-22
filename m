Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981250;
	b=d9PNW92TNWINYYmQPDpvxKO45k49gpScYJvzl2mzgMNUKTwoI+ZrCjH8XNgacqq1q10+
	 EZJreSLcsiipEeYSdNYQpv95ZYeCqkS4YPFDUk7V8dun9HNqszH3ZiLj/xiyfmJfWxcYC
	 5Q56R6hCwNtrwuLjf5Aw0kjLTUIBKm/HuQt0CS8JusBXXnxrqR605/MJ1oUZUoVGdnoBX
	 RjTtYq4I2ou3TsnaQTybQmBJNQc0zownUs5eGINj6tKsThs5uzfjohf/ddn5GIGJAWOpU
	 iWktgmOIPYFLNZDrx7ydEmRklYe3bwAfbwvxJBOTZL0wDoCbklliOaOikE23iXTmRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QrdEJ/R96W72ajBjyH0W6Pz9jiWwxJ+njlRxeXtB/us=;
	b=qSBXY+Z/HK9/swti4eR/XmLJq4Bv9p3LX95oGk1Bbh8BwlOOiAcMs8DHD5WftNUSalhC
	 MMT8aTTYSqZgPic5EmnaWowhCi280Py5o6nGpXVKyjFjW+yD9eyDzzuDOmjSkhSi6yN+S
	 FSAV0+2yaZWfmogrS8/yuKwYmLQF5sR7u67EYhoAaws5AFncKN2RLe9O8xwTknNLs5L3S
	 Cka49uUg5ogu9D8Totbk3P+e9tzMVTKbae+jyRQGZLKhHxwY8GsU13sdxxgA6HxRZB13f
	 it2iB93rIDKEV1GQI0ZS5Tn6gM6TU4wwWFrK7jhec4YKGn7xkZ1rG0xWs4/7NTGJ38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9y7pIO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC180606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9y7pIO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4C71F000D9;
	Tue, 22 Dec 2026 23:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981250;
	bh=QrdEJ/R96W72ajBjyH0W6Pz9jiWwxJ+njlRxeXtB/us=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l9y7pIO3tvTojeihm6as2JmbGwVm19x9q/BSDNmQmk/ytAvHNHFYDJvCqU966Ndty
	 VAzxmM3URMLSqfbXsf4RNnlMcdpJ6yoS7uegcvmlJCOZ6XQ1hFPOV7sXYh2pBGlOES
	 L7uaGMxlxWcppnbSEzVI59jRVMv40dk4zu+rPBKuU7bUQUd3VeUD0qqyZu/Ierw3T+
	 wCKH6FFAkcq/9LwDzhQAJDxdFlngR3B/k7hyakoM7xIvvyvtGZHXLLnvW0dMQcDhpO
	 sU5eCzNCz7s56kRZfYaXZ3SvTmsWsQpPmZLPa0A10RSBZtWAi92Ovuavahq3kFYJKy
	 D+YrGpGJ/Jm0g==
Message-ID: <sashiko-outbox-285131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: usblcd: fix use-after-free of the interface on
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222230810.3578421-1-zhenwenliang@google.com>
References: <20261222230810.3578421-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:14:09 +0000

> lcd_release() calls usb_autopm_put_interface() on dev->interface, but
> the driver holds no reference to the interface, which is freed when the
> device is unplugged. So closing /dev/lcdN after the device has been
> disconnected is a use-after-free.
>=20
> Take a reference to the interface in probe and drop it in lcd_delete(),
> as usb-skeleton does since commit 5c290a5e42c3 ("USB: usb-skeleton: fix
> runtime PM after driver unbind").
>=20
> Reproduced on next-20261210 with KASAN and a USBLCD emulated by a gadget
> on dummy_hcd: closing the device after unplugging it gave a
> slab-use-after-free in usb_autopm_put_interface() from lcd_release() in
> 4 of 4 runs; with this patch, the close is clean (6 of 6). Not tested on
> hardware.
>=20
> This problem was found with AI-assisted search for siblings of recent fix=
es; I have reviewed the analysis and the patch.
>=20
> Fixes: 7bbe990c989e ("USB: autosuspend for usblcd")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222230810.3578=
421-1-zhenwenliang@google.com?part=3D1
