Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300364;
	b=aF1TOp/EPBa3SScQYwlidx8l3sibtQbhaPGKhGh4ORFFjlXwq6splWHZaOH0JFp9phiy
	 AHaE99KuPwb2r30qfXhE7Fqo2VS6xnuzTF7mQQUf0lb30yqNOgpbYAFkYpV8NFTZqIedl
	 Lr5mO5AxMMKRZHMUqnKtA/uSmYu1oh0vHVyLR3XrjfgzfqJuXI8z7battRgZC1oimi3uD
	 uMtCNetCdcN3kLI5J8Yaxo5yZMxBFzfBo+i5y06Hn4cElk9v9BWyGqan2pC8OQgrEeaAM
	 IAF3+GCAZC8Zp2kmcOtydyoT2DsGIOObXKLsd9tvfTNkMcCoAOXEIahslA20776OKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3zSlQglrveGCH2nSBIOiWPwUG1/iIfDGpqIAcrzrLd8=;
	b=g/oCwHQpcY+ICw1obF4cYHHOqtOqjPJ+9dMA+t33j3+yensntaHsMI+v/kn0v0c3BbGg
	 mk9yzVbpB0xSoSim0MTPkdOiFgiE1ztJb+NguepIKpJv6205w2x3+sa6HotEHKKdbIxpH
	 Idb8Pl0m51yTvjAS75FIHSACvIzcZI23FV1cTcYdaVBWPBXTkyht4WESHN1+/Z09TwHm4
	 dLs468ix/rpMhtRDr2whciJ9EFxXxfnVt9sIJKT44qddxLETW4WFpMiiMdicwMIiFFLTA
	 q8tjk6oxtGsB2V+XpwX/WRPbRPisVzGVm/kNkHTiTtn59uEmyw2aVBPAN64xFtiZOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLKxUrLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02747606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 15:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLKxUrLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EA61F000D9;
	Sat, 26 Dec 2026 15:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798300363;
	bh=3zSlQglrveGCH2nSBIOiWPwUG1/iIfDGpqIAcrzrLd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLKxUrLUsHNVeOmhELrIggJX/4Bdexvynfu1V44GYdlouN6E2TMMAZUCN8bCFvOo0
	 vr7D5xdPm6ZPxYTGPpJvqMHkvQdRIP/P5suXOeHzhMLpaLH4r47cilGeeF+45bBiyh
	 keT0q0hCoLha1qg73VmlBGjIVZCRvuab0Xkn26z7/pK2MRmI9kneM/XQdoZZ/cA22h
	 r5J2H4GZFip6IwMMNrpKXXkfQeaq0qdshMwooYuVqXUQO444OgWfP6NbZX7AmO5Ccz
	 ellieFUTQjsVp6+nczMm7/1j3QUKRB1VxfZ3WUHtJEncXeFkcKM7Sk2xmpm7KbwFed
	 IBHCyU8aPEFYA==
Message-ID: <sashiko-outbox-289079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usbip: stub: keep URB array state consistent on
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226154101.1108001-3-bestswngs@gmail.com>
References: <20261226154101.1108001-3-bestswngs@gmail.com>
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
Date: Sat, 26 Dec 2026 15:52:43 +0000

> stub_priv_alloc() links a zeroed stub_priv onto sdev->priv_init before
> stub_recv_cmd_submit() allocates the URB array. When an allocation
> fails and raises SDEV_EVENT_ERROR_MALLOC, the usbip_event worker runs
> stub_shutdown_connection() -> stub_device_cleanup_urbs(), which loops
> from 0 to priv->num_urbs - 1 and dereferences priv->urbs[i] before
> calling stub_free_priv_and_urb(). Setting priv->num_urbs before
> kmalloc_objs() leaves priv->urbs NULL with a non-zero count on
> err_urbs, causing a NULL pointer dereference in cleanup:
>=20
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   Workqueue: usbip_event event_handler
>   RIP: 0010:stub_device_cleanup_urbs (drivers/usb/usbip/stub_main.c:356)
>   Call Trace:
>    stub_shutdown_connection (drivers/usb/usbip/stub_dev.c:191)
>    event_handler (drivers/usb/usbip/usbip_event.c:79)
> [ ... ]
> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")
> Cc: stable@vger.kernel.org # 5.4+
> Reported-by: co+66c3f58096d0bde8@bugs.sh
> Closes: https://lore.kernel.org/all/J3vQPnNHSkQ6YUiFvu1bk8ai3Q8aZ7a9J1Y7%=
40bugs.sh/
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226154101.1108=
001-3-bestswngs@gmail.com?part=3D1
