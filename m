Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773689;
	b=KrEU+K27KF9RlzL9I1StkB/H8w1xYM/Y3IyeFigdL2RT3nZoYMBHGY7qh67e4JrbGds2
	 TrnzUbfey50M4D5cwzr16Wu8xlTdHN5QPl3fC9lAR+diw124pN+PmHtQVRO89ljuBGLrs
	 tjsDPmUk2+sVMThtyWjxLbwE+tAN4oFICJUvSmEfi0t05XjY0Mz5j5N01enf7MQKolDZy
	 WhWpDQXhYfJgUmdTVtjNhyqkPYH3r3a6hfH0AKVK3gQTqNnHZj7uvtrw0msg0hQFYtIu/
	 T/ZHldCrnUQZIWgFYuBWdTWg818L6GMgkQysH5a1oHBQd/XDU3L8c7gCU6HqXqSth5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l/F88IdteQAtk5+407F3zUZLFomlY9D2Y0aqrQ7l/m8=;
	b=AN2SRfn+fNiQcko+3Pz4PjqWM/aV/Cx7gSn3YjPzhJRVooWvheTW0I59vv65Mymc85pM
	 e2nQ/z/qelc4lMv6Sih+EuA0/u19cjO+ery4yI5B/QHP1GPKTlDnICY5joSAVN6NZN++T
	 KHvp7e0VTLV8qggVRsh8K/EbyJHxLFL7iGVy3U/XHHIfgOyq0BFi7iUERjsxKGui5292W
	 nc3AEedQmDyUFfisiK4Ro+chwldIgdDJWcvVWAYWT3E0OEz1Vq9WS6dl+kzUnTt/nJo1v
	 V4w1AY5SnFdgQxhDSoK7aPhXnaMKvLNNDn1koXrvMYJYVOph4LRBwh6mxt0yU4GIo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiDVW7sT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9676A606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 13:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiDVW7sT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E18B1F000D9;
	Sun, 20 Dec 2026 13:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773689;
	bh=l/F88IdteQAtk5+407F3zUZLFomlY9D2Y0aqrQ7l/m8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiDVW7sTO+7p+37Q1Trr5gEkv3zEz9/j8mLJ/VUh1TiQ9uds1rOG7QTMiK2dvYYW1
	 j9T3K4BzUs2pMTPBsMHlQbBP2u07IBDDo8lWH8Mr15qLetIbakLx7LGZK0wozJ5oSy
	 02zovSVyMPq1Dl63Kr1IFkNtH+gPcv7WlsJubYbcNw35SrGcWY8lTlEU0OTUlF/2+K
	 Se6Pv2D98OGiGZnH1hyQzLQh2NGc5sFxBCqTzqWixGTGFqMfWi2njC9nepzeTlIXr5
	 ztmQcrkGiIE8O7PciVdA5C6Abi+sp5+TZxgWXy6yWz5FbNIAj7KQSBVeEyYqHvhu6/
	 9xvv2MXF8V8ww==
Message-ID: <sashiko-outbox-280377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Add SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
References: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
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
Date: Sun, 20 Dec 2026 13:34:48 +0000

> From: Mayank Raut <msingh2127@gmail.com>
>=20
> The USB glue of the Amlogic SC2 (S905X4) SoC has the G12A register
> layout (two USB2 ports, port 1 OTG capable, dwc2 for device mode and
> dwc3 for host mode) and works with the G12A driver data. Add it with
> the G12A compatible as fallback, like S4.
>=20
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-sc2-usb-v1=
-1-e87b05065763@gmail.com?part=3D1
