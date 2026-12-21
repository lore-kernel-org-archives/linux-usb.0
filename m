Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874755;
	b=B2lV1nbOKwJ2sVXwTYWQnlntBu24ggAdF4EI8vo6h71Zyn+Dshd+AY+BDtYfAp0XtiP+
	 YaiXiqG9GezV7KqwKgJNBaHrzjxX7DcByZPc0VujaYpmLBLqgJv/1tg/EBX4Dsu18bH+x
	 m4hTkeukeZpwNMdraXwtQQ8qEwsWi+R2Hl2UbAo5Zd1UbNfK2GgbWMB+FVA6bJjtv1HAC
	 ouMHSfbxeDL3b83LAbhuz729OSQ33OeN8zCjCKuxJ2GiVf58TNSnc/KWl1FrTuhYE4JGS
	 XShjefZhO/7C0a3odIGCbgql6RmoKhNUVm/N5ixVglke7EqnK26+WSdjA8j9dW7UOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q1I8yBfLx4mxkmc3Q6NE0Zt4afeEUbZ58FM97Ad+7do=;
	b=KWvl89O5icRUx7uHkaVDuDZ0qmRnNtljRNLyz+lLwUSlhJVDvnGer++2c4X0HpKoOCVK
	 A8ZMiEmsdSCf8C/vfmdjqkGOT8KLRfd+DNvhZQ9TCy+9OPqAycwxvRTv+r0Wre6/sHqVI
	 e0KABosMQPQVtsVHNx9ogKXNkwr7Y0YjbAEnS7ptLl73mffmLtqMwQ5AKLmIQmzdhw3Gr
	 C+rWUgEKdVDjYnqlUtQW7kDgehH4xUdHAevbN/W+8oa4xGYFypds+QswQubicr936Wl/K
	 aCaeptsQ047KnJBDSGrGFQ1AF7CUTgMzwEDpDGICjl9TPynat8GWJtWBXC49l8ZkMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XExNdK3r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8308B60B909B
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XExNdK3r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AB21F000DA;
	Mon, 21 Dec 2026 17:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874755;
	bh=Q1I8yBfLx4mxkmc3Q6NE0Zt4afeEUbZ58FM97Ad+7do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XExNdK3rdy8FcAdozS+E4t+aFA6Fc7A2U6zE9u2F3a80CmwXTaLLJZV4lZ6fIx0aw
	 ud5MygpcKjGniZWlEUGk4Kdg3pxXD4UlggGNic3sY9ILjHtM9XbmxHaVb9dk5SQavm
	 USBWhyFzHJNLzDuH13SU+4VO17ofNBjJeuA8nmkr6QfkTj4K3NEMlkcuclC67TPQ3J
	 Igbg4J6cg9JVIKTo1OpQMKdEnfYs7totdw2WIVxRUyRHw7ZMHWY9fLIHxKjspAkGW6
	 KQ8HfDJ5z9WHuCXjU+9C0j8gvUuB2GbETHzeyAu5/mVkMckZoQCcVQxZx+KUoNPDbK
	 UXDf+J6qubf3g==
Message-ID: <sashiko-outbox-282151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] net: usb: aqc111: fix set_mac_address
 return value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-173-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-173-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:39:14 +0000

> From: Hanson Wang <hanson.wang@ugreen.com>
>=20
> [ Upstream commit c3a1ddd5e116540912441606a2cd4b944be1622a ]
>=20
> aqc111_set_mac_addr() returns the result of aqc111_write_cmd() on
> success. That function wraps usb_control_msg(), which returns the
> number of bytes transferred (6 for ETH_ALEN) rather than zero.
>=20
> Callers such as netif_set_mac_address() and bonding treat any
> non-zero return value as failure when setting the MAC address.
>=20
> Return 0 on success and propagate negative error codes on failure.
>=20
> Signed-off-by: Hanson Wang <hanson.wang@ugreen.com>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Link: https://patch.msgid.link/20261016124858.1939743-1-hanson.wang@ugree=
n.com
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-173-sashal@kernel.org?part=3D1
