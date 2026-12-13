Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159649;
	b=f+BuNANvTaoiJq/3xaCSdS754U5F2fhMygojLiD03rURb0+VqvPV5PXN8N67shM54uok
	 8UI5XFoYyFiIbufGux8ICdGumLVnY3p+0+JVwC6MS6FQATkpVtv/yWy4yIFUXxub/INrx
	 oCGg0WszhlSy4YdfYd9ZjGrjZHjGm31q9F2D+hpwDNePxxEkbfy0BB4jaOMgBLkEX4Bhe
	 o7z+spuPkKmbrGGc//llYvfACuT3AszmZ+IQ8v22NX88PFhAJvwLfm/m/d8fEKLy2hNKX
	 t47C7UOjDdmpKcTLAqyxtTuC/p1i3VcSFwqkfVLya5mezQo4wQ8/wU/YDED9YhcPmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jXgnEYtXVhEAzj2dduulwcbb9nEfdHXtrA6Mxagy10A=;
	b=4/FCAIXPYenf1OtFOOguwdb9Ss8YvGqDsD930Y2jbk5bee3iGWjYU3cUJEVyIi5/b94G
	 hq06goV3/0wQEr0HxmDlnn0x4HrzfWAkpBkBcKrnuH22ZkccSibU7yF4B3kzvei3i6+xB
	 OAqz3VV7WKiTNeyd0uscB+m9BZVhJqYli6cSve0WVDESxw3RNwZCqwXxpbBBy88E6qv2r
	 uMir+AKWvsD3wYHx/zX//BD/Gcu3XMCkpa61FrGaV7IYcqhbz0/sGm3TWDsucXBCQbzLc
	 IvFo0j/3NO+iJrF9psaSC6h4sHjLEC1iVXzrs9moP4j5iA1/AXt15SmoG2xZjX8ArWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CDt/u7oq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6829E606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDt/u7oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0841F00936;
	Sun, 13 Dec 2026 11:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159648;
	bh=jXgnEYtXVhEAzj2dduulwcbb9nEfdHXtrA6Mxagy10A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDt/u7oqi5NKzW2vKR/ZC1Wtyfz5l5e37xTzb1lmGdCrnB3qb+uDBJ9U8AfYR2ah6
	 KCZFzeDJYeQxT1PEXR90oJq1KqFjLUweAPoDXAvxUJhzQsgLWg5h26EWps1mIzfUZK
	 ZhL7GJRvsjjMfuA5sQ+3Q2bdwG+LohWDhkBXq69ddKEA6Xn19xfJa+Dxg4q9K9fNAh
	 r4DNdg9BBatalboMiId8xsrcfAiEoQgsHBQ+dqY5LMrmdN9w1PeLW/ylx+eGx8uYRe
	 6K+Mm2xOaOhKZm51Hj4ZRNaHfsgPvJ+VCUF7qXRgUCsJjspxYckBRZIiapUnMUHMdk
	 4ELE78MPmYB/w==
Message-ID: <sashiko-outbox-266653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_hid: free a pending SET_REPORT buffer on
 bind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105328.239092-1-vineet789thakran@gmail.com>
References: <20261213105328.239092-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:00:46 +0000

> When the function has no OUT endpoint, hidg_ssreport_complete() keeps
> the data of a SET_REPORT request from the host in set_report_buf until
> userspace reads it. hidg_bind() sets set_report_buf to NULL. A function
> created through configfs is bound again on the same struct f_hidg after
> the gadget is unbound and bound to a UDC again, so a report that was not
> read before the unbind is leaked at the next bind.
>=20
> Free the buffer instead of only dropping the pointer. Take read_spinlock
> while doing so, because a reader that still has the old hidg device
> open can take the buffer at the same time.
>=20
> Fixes: d7428bc26fc7 ("usb: gadget: f_hid: optional SETUP/SET_REPORT mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105328.2390=
92-1-vineet789thakran@gmail.com?part=3D1
