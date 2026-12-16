Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415695;
	b=nL0m/dk6XCwS5tSa/rF44kZG4pJnrn9PUTHy0Od1UZ7+uz8QH/fga4WJXgq+8K5gJr4v
	 RCIWqNKpvyVDHSQ8676t3838LleKCE/RqeI42m0NKZ6sjRBk1I0uhkY5pqqZ/P02OOSoO
	 gwQ4UulYbvniyZfH2XZTK8VqukOF/CONydChjPW5a8KQtNNRTlNZ+5IqGbLvEPwKx6uQ6
	 HxeUg4h9ShGIjLKl9ucQOJ3FfrQ9DyOEOTi7Yaus5B4qoi+fI8ZHUhPDMbrjT/IUU0ZcH
	 c6K7LnXlIjC29BMJiBg+cJi/ZUU9FC+iVvbE9Dy2EgOE2gbQMDUVYYbteK4NXnZoS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=978gBa+++7iSPxmDyNiFhuaH8pkDQWof6dFg+gIx6Yk=;
	b=vgDlYH0tZXgt0Q4iqbCMlleBjRiJnDuVlzbjLmruoJfF8rtv1QWdUJiEQbK+xx/2SU9r
	 4az2S6o6mSu9EOmJdhKYc+VOTImEsVKP2pXnuZnuwpHKhqYrVwffjdpldSpGI8Ya0rvH8
	 iUmqZc5dgev4FfLxrgarXsShfSQURxZiABW4PeDurNF+z98l7138zqz8KAMpy1ryEpmt/
	 7d8sa/KFDPz+REV4Vg8T5U5AdnwNbITQgCwVCDmdAYmYXjMmJfEGAMnjVapLCVRmkxJ8S
	 r+NmeAL03nqmNxHcn1SM3PwcES84BO5k1m+a9zyNrsrnx5Dbi0R5BSqC3BmVqig4IAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy1Ioe9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231EF606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy1Ioe9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE7A11F01565;
	Wed, 16 Dec 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415694;
	bh=978gBa+++7iSPxmDyNiFhuaH8pkDQWof6dFg+gIx6Yk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uy1Ioe9Su0qjcgcKrz9/ACUyG4BjeX4bAkddcj9/OH4OXTQ/4nQtsqEtPchg4QGPN
	 67JSHfTA4g7mRFvpZuOp8OHjBYTTEBMP21pODNDsrHLbGho9JAcmElyDVK8StabFWY
	 fq/G3VW5WtTwl1zSG6nqq3+OUcNXo8aIgI9k9iFutnGISfyUczEidVzcvy+TPItjQr
	 Z2snmN2u5zG14qcsWRNZJy9jlePt4TDnKwhaIcjm9Kjjf+UnlA44nmNbYIf9sBjPQP
	 53Gn0y7Sx+QfQIeGOj/v7sD+sG8rkVYnQ8foLLI0Ofvm6A/reiQd5/8Dc7Iaa8kb1j
	 Y31CmN4ZWk21Q==
Message-ID: <sashiko-outbox-272700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect
 before xHCI reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yang" <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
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
Date: Wed, 16 Dec 2026 10:08:14 +0000

> From: Xu Yang <xu.yang_2@nxp.com>
>=20
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
>=20
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling. If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
>=20
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
>=20
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
>=20
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
>=20
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095703.1215=
657-1-xu.yang_2@oss.nxp.com?part=3D1
