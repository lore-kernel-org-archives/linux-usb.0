Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702662;
	b=Y410eT4saRYhn+lDp8UK8FR1k8Lw6z3F8/fXT8aoUb8BTOE/BeOlFDoShw/OFQR4PYJC
	 +kF6KYDHKIuR1sKgcRN6WypoaH4itAd72ZURvtjD/PoHcmy7QxI/mIrbgjB/tIdD8e33b
	 kF2Z1XnHzaOchsbssGFYOxx0Zj3Ll5tMqTjDcmfedfevZdTXUyF2TmF/Z6yjv/cYAOmQK
	 9TQXRC73RN/OBmMqSz4p0cyjthXFhDH+9K1pXdDEA/GOaWVYFtJo72BpDlchsN6zVU3eB
	 lsuo2e7Le/GxrZfczzjdJbpHYSm36Kz8Xiti9b6WJaLgve5HD+kJtK7TugxXhOd3eCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cFPceMcPZ9FalkXLm05XmNHuklVCCrgGzhrlp/yx8Rg=;
	b=JgyZ6HylmwK58h/buYAAcJ9aJcfZmcIz1E0LQsZCB2KoqsqOlm8le5zWPqTLOhA+dTg1
	 uXREg6SjC+FrAjnPh/zKOstBTR1o32yJpfgYQVW8+LknqvQkl74HobGSz0/93glb2v87k
	 PUUYJMvw+pwHy+DjoFQlESpGgVcoiexCRy/59iCYnYTF/cC4vlc3bn0Nek3UHn45eAC4B
	 AHzJNhZxD9fvwBbAUteluLFXneAmI5TECgl1ZERtkIBtIs268MVYf+++2uBeCU3mHSBps
	 PZ1byd5Vse4ZMAh5h49REtkJgtCyjwZvFGdUuVuUG7MZ4kvzp02QhxpILJYiaQWku1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ4sMxcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825D6606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ4sMxcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD711F000D9;
	Sat, 19 Dec 2026 17:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702662;
	bh=cFPceMcPZ9FalkXLm05XmNHuklVCCrgGzhrlp/yx8Rg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZ4sMxcjkuFyk7MebU6CZpkD2oW5Nli1E+rSEuVgCFlR4dgaUUPbYFLSlVqFH3uU0
	 O3a+5YCA1e6AqWj5NrHSKN2M/PMtcBh+8KuOt+mdqX7StblYy6MVx0oAiMuf9SJnDJ
	 Notoh5n9I04u0R1lwI/JSPYhYOxYtuiaBxz5PVzl8PaN9csZDDjHN1bH0907swK+9j
	 NVlKhzQawW77u/D66Khr0u8FAt7BddpRnVN4btRtmJP6NhGXAAQlLq5wCfc0HkMPMQ
	 JG8lBloBAsYb7MvP+VS2r3BiA15CpaGNuWaIxJhbaPsHB4TUV4SwwQeETa0fb+c3if
	 +LZ80yl+DzXvQ==
Message-ID: <sashiko-outbox-279714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi_acpi: Correct the connector count
 on Acer Predator Atlas 8
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Melikidze" <mezigore@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219174009.240284-1-mezigore@gmail.com>
References: <20261216184651.81383-1-mezigore@gmail.com>
 <20261219174009.240284-1-mezigore@gmail.com>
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
Date: Sat, 19 Dec 2026 17:50:59 +0000

> The Acer Predator Atlas 8 (PA08-I51, BIOS V1.05) has two USB Type-C
> ports, ACPI devices CR01 and CR02 under the UCSI device, but its PPM
> reports bNumConnectors 1 in GET_CAPABILITY. It answers GET_CONNECTOR_
> CAPABILITY and GET_CONNECTOR_STATUS for connector 2 like for a real
> port (the same capability value, 0x03e7, as for connector 1), and
> raises Connector Change events for it.
>=20
> With one connector registered, the events for connector 2 are rejected
> by ucsi_notify_common() since commit d2d8c17ac01a ("usb: typec: ucsi:
> validate connector number in ucsi_notify_common()"), and nothing reads
> or acknowledges them. The PPM repeats them from 10 s after boot, with
> nothing plugged in: "bogus connector number in CCI: 2" was logged 2119
> times in 10 minutes (212 per minute, 12,700 per hour). While it does,
> nothing registers a charger plugged into connector 2's port, and port0,
> the only port, does not follow a charger in the other port either.
> [ ... ]
> Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
> the device.
>=20
> Link: https://lore.kernel.org/linux-usb/CAPv=3DdGA4maJEzJ1mt6udD71WFD8Sbx=
GFfun5Hg8PpvGEb038HA@mail.gmail.com/
> Signed-off-by: David Melikidze <mezigore@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219174009.2402=
84-1-mezigore@gmail.com?part=3D1
