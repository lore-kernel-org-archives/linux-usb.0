Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009648;
	b=1BRmT3cAsreHBegFzDWcffyt5eaehcQnArElMqt42BR9AfclZOZ4NM1o491WiG1zaHsD
	 di6EDcqrXTygly1kbbCWETB9M+HWNSJ1Z5QKD7NLciZyNibtJ1w2j3HsO0NRC4KBFi1U1
	 ddD7msJ9gmDbKvYb/KYZ2Tyb8bKYrH8t1uY962qwOASbbrT67MaaB3dEtCEKRUAp3sxrj
	 0BtN8gSfVYp/wMSQ46BKl2Jkp/ZuGe201nQG9M1Trz4pG5mPVLARfP+SlrPzH0g5DWyUP
	 8jvrJfhThwS0w3AsSLX4lUD/VNpDfU4h41Z412VW8d5nls7bcyvqqos7U18uQ3tPZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6TxXotdrFFQ24o4cGCfY3sc+FZBGQx24GTkDdOcqka0=;
	b=Vc4MXOnx9Pc0U6v8qAKQ1SV4ghnA276u7RgHPwPh37uP/XXNUzPzGzHjITEhAdWpsgVX
	 uFz3/rNMmDxR/yjVQW9Gd0KRylWmZH4mELeuXF52k5jJiLd7y/UIxZL/38bgJyEhLQdPf
	 kRlJNkliIv2Vow7Vuoj8zu0qh65DnWAciyFPF0Mqq1RcQlUYYyKW1E2ASxBLO5+9cHg+R
	 ZCQzuSvaXVbbORy2BWZOGjvrDDLjNONcOj4bxWMf5IKxG8kvUMctqHX6I6xNHItNLhJIX
	 AKTmb3cHl1TXOabR9XZyk1IZbaIbhguSl8sw3oTzLrOnysO5koJk427hm5dffC8UbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S+I6H/y4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCA6606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 17:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+I6H/y4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60F01F01563;
	Fri, 11 Dec 2026 17:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009647;
	bh=6TxXotdrFFQ24o4cGCfY3sc+FZBGQx24GTkDdOcqka0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+I6H/y4zA9HTwk+lm63VV6xbJdJ2KMf+xALwYRrgf0MH7pkel4ygGnpB9GTM6FtO
	 uPf++jDB9uc56qvh1R6ZRYUL66tIR9XhxoRaSYFCTYkY7ZJZbY31I4ZN+GIu9u/GsZ
	 Cifm+5A6WBZIV6RETflf1yL8r+il3aUTpEEVRccYvcz6pfM9DqfjGLqSEnfdi497PQ
	 g6dLaqnj1zm/65rHZ77hctKbgkT+WmWQbhdyt4whI0Ssc6wVJDUjzzLz3OZfQ6y2mN
	 AO/wPjwSa5+CxQI3tSOjCg5smlx/J5KuvfLrTuECoFCD75wJtUWJwe29XhXLoMPvtB
	 HU29ueRpaWi7g==
Message-ID: <sashiko-outbox-264099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: u_ether: refuse to re-register a failed
 net_device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Velten" <nicholasfvelten@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211-fix-gadget-netdev-reregister-v2-1-b409c8d162be@gmail.com>
References: <20261211-fix-gadget-netdev-reregister-v2-1-b409c8d162be@gmail.com>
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
Date: Fri, 11 Dec 2026 17:20:47 +0000

> From: Nicholas Velten <nicholasfvelten@gmail.com>
>=20
> When register_netdevice() fails in or after netdev_register_kobject(),
> it returns an error but leaves the net_device in NETREG_UNREGISTERED.
> Such a device can never be registered again; the only valid thing to do
> with it is free_netdev().
>=20
> The configfs Ethernet functions (ECM, EEM, NCM, RNDIS and subset)
> allocate their net_device once per function instance and register it
> from the bind callback, retrying on every bind for as long as the device
> is not registered (formerly tracked by a "bound" flag, now by
> device_is_registered()). After a failed registration the next bind
> therefore calls register_netdev() on an NETREG_UNREGISTERED device and
> hits the BUG_ON() at the top of register_netdevice():
>=20
> [ ... ]
>=20
> Fixes: 40d133d7f542 ("usb: gadget: f_ncm: convert to new function interfa=
ce with backward compatibility")
> Reported-by: syzbot+85ede281798faf736677@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D85ede281798faf736677
> Signed-off-by: Nicholas Velten <nicholasfvelten@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-fix-gadget=
-netdev-reregister-v2-1-b409c8d162be@gmail.com?part=3D1
