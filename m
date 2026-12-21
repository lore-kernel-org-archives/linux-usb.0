Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864456;
	b=wqU0QH4q+rI0WcQxJZCSBUWTVzP3uM4l9tFVt3vVzJGrBZ+T0OrJpgq2mOgYUavCuXEj
	 1gPnKiFFXE8dBGVkB0G/7A/9+uteCeUu6h+H0LJ1WTx3WycWv3bcpA0elFO3A9Fp6z48P
	 b8q0c5Ca1TbBufUgbK+zvlcU7yCofZO8AZHGg3Cw0YmFsNygq79jFIL0eAmBr5ebAEooU
	 OCY5eDsZelzBzxW8fuwiMuG5NIWeJAEZ0lRqkheHydj3R8gcF9rc9JTNIKHWyqUkNsk8P
	 5EEwtIddCGrPvykh32yR3Rpsns+CGIw7vj5i8NYgKvhJkrxkwoEF1JX1UckA4HIzsMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B3/Yel3ERE/Uf6ekzuDwbjImQB5X63xeuroeEMGPMfM=;
	b=JW2eFVFzHIScNdV1UAurK2My2d0JcIfsZ63dvz6CXvyfTFX7JwmeKZ2l/qFKS8PbY4rR
	 7YNFnCsCaw7CGlWFxYe9utIkhkjatRS4owtzN0FVybLVwub7zWyG7eM/2/kSvBxox0fVs
	 sxeMz4l1Ba4i+sRrd5fnIpUHW3O1VMZZrFBFQh7NMp0b4fZYbtVvDtLQSUVj9ain34BKv
	 2piGoQCMXbkdLEUP+7VZ9R4Qok44xJito5pax+nZOE7prFdB4ByszVoCxDuoYNnybOktr
	 use4Inwatr4+PzIg93KREAGFPp3eyNRheYNUttDozGjKjDNRpz43VfHWf0OY1P5DYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YsPPdkY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3DD606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsPPdkY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533CE1F000D9;
	Mon, 21 Dec 2026 14:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864456;
	bh=B3/Yel3ERE/Uf6ekzuDwbjImQB5X63xeuroeEMGPMfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsPPdkY/Wu5ddnp+3YWWHM7OYkefN0DSUiCM9eU8KydsqguLnqX7HmXgi1Baa9hnx
	 SxN8i/qbCkoOPmoAR2n37RH/ZBy6j28wsvAEpzwLruV4RjmIA9NNojUCd6b23+jm7o
	 Dq9bDn5jOjl78t94ygOP8oLkfnNZ7mf2c+T4f2nHW9KNV6gaTuJcOMuljzmt5P4jb3
	 ywGaDzExDav63WCBg98g5ReJO+TM+FHXQgOi7JgzoXXujpbGYEFOICnW/msuZWC9un
	 E13b7GgA3RKtE8z+I/j8F8KEKU6gVs6ITcisZkgzh6fWfjoxAJk3KHLKRYLaOQ6zJm
	 yjAq1TJnbjz3w==
Message-ID: <sashiko-outbox-281827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: fix the SVID used to resume Discover
 Modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
References: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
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
Date: Mon, 21 Dec 2026 14:47:35 +0000

> tcpm_vdm_discovery_work() repeats the step of the Alt Mode discovery
> which was interrupted when the port enters a ready state again. Two of
> its steps build the Discover Modes Message with the SVID list of one
> entity and the index into the list of the other:
>=20
> - In VDM_DISCOVERY_PARTNER_MODES the Message goes to the port partner
>   over SOP, but the SVID is taken from modep_prime->svids[] (the list
>   reported by the cable plug) with the partner's svid_index.
> - In VDM_DISCOVERY_CABLE_MODES the Message goes to the cable plug over
>   SOP', but the index into the plug's list is the partner's svid_index.
>=20
> The SVIDs of the cable plug are only discovered once all modes of the
> partner have been enumerated, so the plug's list is still empty when
> the first case runs: the partner is asked for the modes of SVID 0x0000,
> which it did not report. The partner answers with NAK, and the NAK
> [ ... ]
> Found by code inspection.
>=20
> Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Dis=
cover Identity VDMs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_758FD31C4A5=
7EBA75B14CB050CA514794008@qq.com?part=3D1
