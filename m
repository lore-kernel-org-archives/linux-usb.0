Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065655;
	b=ed5BHyECNeePXXTcPAUKxYjRgxd0lrmePV3XfovAJxQLdfgbxeOaFxReaF6TfwykoGe6
	 pxedyckvSyVCDjoEFtk1XCS7v1mL2of2O/yXy8u62ntQyb+0ZvkURuNtmNoVM4GMenN3P
	 qwgSYiMJmH+ZQnyVLTpNG64Rd3pzz/jp//YA2Ezwmci2/vvhiHZ/35wN8y9Czt3Blmwo6
	 XDIISrmTg8jfU8yXqugacBTi/d0TZ8vgRvO06coEwha6tRfPRJDz8LT8RqKnb75Ay47QO
	 jiGzwIg6Z8XY2fdEaHRmEgzcipyHab0q0U98BRjnWHURoTJQhKA4oi3UtsiHJBy3/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NU5RTTugdGZFABxlmE7/f+wsmWbafUjniZMuMiP0pFA=;
	b=IwEPDtM0ttjE3G0DM3+DSjhfPPchy2sq+42+y+isjuwk40WwHfil3P5+idlXaVGrWSXj
	 ik2GGGlilwpspa6JpZ+fJeuxP3R9C+9J0CqcdKIlc3fLK1LiPQYaD1xPqcL6HgySIUgBf
	 DsMqcFduTFO0BOma9cWBPsOcfSPa8mPJBVFOQriIQPFPSB71HOGEETH4wYGP73L50+ElB
	 ckZys1WB5LFEQdCG+9gIBJX7cnoc3ARd1lJYm1BgxHGsCOl3A+cWdm8CF+vKuGGBgDoTh
	 8nIzJatSxlh5BFsoXWpWXJbfR3hN/UOaY0GNb6O63KDU+NSIGfgAPksGRNXYkWjboQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxVU24R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10249606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 22:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxVU24R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C976C1F000D9;
	Wed, 23 Dec 2026 22:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065654;
	bh=NU5RTTugdGZFABxlmE7/f+wsmWbafUjniZMuMiP0pFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxVU24R+/SKa/wrM5T/rRDWM1WRZxwXSjX/89gTjBZCbIo7RAB4lVttdPgcc0IIhd
	 Z/1HcmK9rzhYnIwe21UlAnIoEKr3pAiq3tx1p96UZAwG59ema/JePKW0e/PJ6jxeR0
	 tYt7o1K1jR/hPyVwgi5uWFoJYCv/9bvZNTpeipefo6A8nwTZQTsFgkc9b3dfqb4Jsq
	 JC7ookFkLYM/cwQGMIVmJdAg+HPX5py7Sg9+wKYVhKbEB4R2riysJXfIoSKPWx3s4W
	 gg0qwsP/hGQTw/YFXxMTtCTZ0/G2Km7/ZeHjvU6E+QBUlqIvVqcTdfoO8sZ24yvPcX
	 hdTx0i2e7UsCQ==
Message-ID: <sashiko-outbox-286629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: core: config: use corrected values for
 wBytesPerInterval limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Botes" <stephanbotesIT@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224-b4-usb-config-wbytes-v2-1-511149e025f7@proton.me>
References: <20261224-b4-usb-config-wbytes-v2-1-511149e025f7@proton.me>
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
Date: Wed, 23 Dec 2026 22:40:54 +0000

> From: Stephan Botes <stephanbotesIT@proton.me>
>=20
> usb_parse_ss_endpoint_companion() stores corrected bMaxBurst and
> bmAttributes values in ep->ss_ep_comp when a device reports values that
> are out of range, but then calculates the wBytesPerInterval limit from
> the raw descriptor. The limit can therefore be larger than what the
> endpoint is able to transfer, and an excessive wBytesPerInterval is
> accepted.
>=20
> On interrupt IN endpoints, where a wBytesPerInterval smaller than
> wMaxPacketSize is replaced by the limit, the result can also be zero:
> with wMaxPacketSize =3D 1024 and bMaxBurst =3D 63 the limit is 65536, whi=
ch
> is truncated to 0 by cpu_to_le16().
>=20
> desc used to point to the stored copy of the descriptor, so the
> corrected values were used. This was lost when the
> usb_host_ss_ep_comp structure was removed. Calculate the limit from
> ep->ss_ep_comp again. Nothing changes for descriptors whose values are
> in range.
>=20
> The problem was found by static review with Antigravity, an AI coding
> assistant. The fix and this changelog were revised with Claude Opus 5.6.
>=20
> Fixes: 842f16905dfc ("USB: remove the usb_host_ss_ep_comp structure")
> Signed-off-by: Stephan Botes <stephanbotesIT@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-usb-con=
fig-wbytes-v2-1-511149e025f7@proton.me?part=3D1
