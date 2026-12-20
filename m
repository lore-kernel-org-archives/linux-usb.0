Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756016;
	b=Ccl0uapibZ6gQQVXxjMMxblZBDm1jT66y9aKdLuMve1VIrxwklv/2dAQsf4I4CaJkuz7
	 RXOub/Q+l81hASMhiA+XBkSbNOThdDEbfL4Q9Tx9Fl0uSrW7SV0kz+sQKxYkrAorS78X5
	 y6iqE/Uv5J/jTU3BXjoK04VfOtn7MrZ9KYjJpOg4yUFj7xEjt1AgbbrReL6l/blqUZd0U
	 GgqSzwLILycpZ9CBI/m7SHNPhs1hU4g5gbIes+fufuqWlVPRVVLtcUstcSq0AuCmvk1aP
	 CthnxGb5YsFuOU+s/expfmofFJ32tS6BEJl0Q768DllqlUVrgPtzrr6yBw8Fl19qDSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b4IHUluEJb9nJkLr7rSX9r5Oiuv5CAtZZmxmH76FglI=;
	b=sXAQVW9FDzP2IvBpracHBE22EGl4MnU6V1eBsjtn50toyk4mzxRxIwA2MAaHfFnLtj9G
	 inT7nCPQMpHSsUjBlfFdi+BU+BUIq6i/PSkdLsdP1xHIYCeHjTJzYdppxoUcJVbsH1H/u
	 mcwV93+LgRtGx6p1yL+WG0+Ko20+9UaXE2siHzpZii62rD+W494fUboaare53ogEnNEq5
	 tGXMAcD88fvg6JTM2LpSsujMb/Xgf/OKW1KB2oev/CoiZA/p8MESaYa0WiGSzaiSZI8ZZ
	 Kysl9FY9SepbxMkRRfidfdW3N66D0G15hMnJyhwTdbwoAe/uUWUpRHF2PBVWWBhMS/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAGonlfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8D6606A335
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 08:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAGonlfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A091F000DB;
	Sun, 20 Dec 2026 08:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756015;
	bh=b4IHUluEJb9nJkLr7rSX9r5Oiuv5CAtZZmxmH76FglI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HAGonlfZuzimNd1Np90Ve3dNt35Uebrr5nzDoNgoLVTzQ0yRnSeocB5+7Vl2QOPU+
	 oGBsmiinxvpWfM0CYKeeElliov+FjjiEMz1pBj6FdNeGS5873pk38kMI9zQ7rthYzw
	 w+ENxcWHJ3VXPv6epOoKSOGD/vBO56xdpnGT4FNuf2+TUahtBORsyptkugIO4mzJb7
	 BVsUKV7FHj3TR3XOfbGA92fd8/+9hkY0lBYHZRmg7ysZTqU63qCRNvGI9Z79FZ005e
	 lAo0id7wl/USatbvnVBjotH5snAHeCdhvfhTPFp27uW3Ivq1wd0kv6RXP7qfJPvPfn
	 +u/DulyUSjENA==
Message-ID: <sashiko-outbox-280166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261220083029.57763-1-vineet789thakran@gmail.com>
References: <20261220083029.57763-1-vineet789thakran@gmail.com>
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
Date: Sun, 20 Dec 2026 08:40:15 +0000

> usb_driver_claim_interface() can be called on an interface that has not
> been registered yet. cdc_ncm does this for the data interface from the
> probe of the control interface. In that case it only sets dev->driver
> and leaves the bind to the later device_add() of that interface.
>=20
> device_add() ends in device_initial_probe(), which does nothing at all
> when drivers_autoprobe of the bus is 0. device_bind_driver() is then
> never called for the claimed interface: it has dev->driver set, but it
> is not on the klist of the driver and has no sysfs links. When the
> device is disconnected, cdc_ncm_unbind() releases the interface with
> usb_driver_release_interface(), klist_remove() is called for a
> knode_driver that was never added, and klist_put() dereferences the
> NULL n_klist.
>=20
> Only root can write drivers_autoprobe, so this needs a privileged user
> [ ... ]
>=20
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding=
")
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dcea0030a649d7f1f8039
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220083029.5776=
3-1-vineet789thakran@gmail.com?part=3D1
