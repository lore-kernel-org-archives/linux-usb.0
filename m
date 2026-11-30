Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078033;
	b=yThGC+1v5TU+hgq8z+bEWnaTqY5ekwhuMKh7ASxDe9PnFJAK2elfCn1iEV+T2KJt6wgj
	 YRB+a3I6igytxsc4fxRMBoVJFPd7L+sP8ZCImLYjl1D3SzMByIjSzB18L2Qc9qAyuOYdF
	 DAwYM5urKFlCFNV0sxl4TETKnldXQz9Qu5SejX1jbxVoSrGR3C7ubgaXUUdvrfM8o12Db
	 88NrKS20GJ7jH/jqUQxQyZo3bN1SM4bqn/826d1+rs3hz4RR4i9dyUsiTpJv5a7P6qLQX
	 VOpd8uneMG2Z12yab9n0DsCyiTQsLLm1L7FlCNLBLo0hAICpTgwGO0ek+RCs3Y9NYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=o3PUbTlLSiY7ycXtn1DH2jtdCsonGUozrosKJpU74FM=;
	b=fxj/X/RF+CL0cwlosv+thuqj4+dnjGc4o5e3vnhjGd0PzrcCiPgcGW54vD3BPJHyxIai
	 JFhtIx2YJd2cBcfhtr/aVVcZd0jMxBVf/glegdIGXaKqtpbh1Lat3bAVGlimQQcD0EOJf
	 lgNvI3eav5tFfffOIr+cr6XsIwhbcQVTqKfLI489gc+azECg/wOAb/QcBE9uaZo2lK7rv
	 3IbN+CIevoYUWkAe3PxU2UyeMRe5IBG1AiOqB4XGWtoNX+sLUP3LE2nQPDFN6dJ+Qht1R
	 cO6b3L/36qQeZTUXPsCX0GXW8QsgJhN68rbu45h8DG/hZrQqPHw76CCBaGhU4cin7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZZzbDTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE6B606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 22:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZZzbDTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231481F0089C;
	Mon, 30 Nov 2026 22:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796078032;
	bh=o3PUbTlLSiY7ycXtn1DH2jtdCsonGUozrosKJpU74FM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZZzbDTYds6D5lEpiB2t8137xAiwVPQ+c2Ll4hSoKKe3JVwn/9aP3xTitwZO6c/9y
	 XEvBW+I+ILcQnNrnNLo50EWYk52zGRtal4wD9KMoDPfxHjco0eMo4EQfbDI3gmEiYS
	 0799ASj4+5UN8A2MK/oovaSKHHPaMsACtX4uuTqJ1X6H51szBhekxt5OEkiLUEjqID
	 rNKX8I5PJCa5mPphVX3VN54bDdycx/9p3PcW3gmgZK3pZ6wXwyj9qvzcIt35uuXobk
	 hKEPptzr+G7qZWiEKpC3fcEQFTcN4neoMbZ3H15XzPwUlnzTxfKOR3MvNR0w/lrc1E
	 l/5KzY10vOhZg==
Message-ID: <sashiko-outbox-242116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: tcpm: restart DRP toggling on Ra/Open in
 TOGGLING
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ilia Snezhkov" <iasnezhkov@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130222659.37286-1-iasnezhkov@gmail.com>
References: <20261130222659.37286-1-iasnezhkov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:33:51 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>=20
> When a DRP port using a TCPCI controller such as RT1711H/RT1715 or its
> ETEK ET7303/ET7304 compatible silicon is connected via an e-marked
> USB-C cable (for example to a USB-C PD charger whose own port is
> temporarily open), the TCPC can stop DRP toggling during its Rp phase
> upon detecting a single Ra pull-down, reporting CC_STATUS with
> LOOKING4CONNECTION=3D0, CONNECTRESULT=3D0 (Rp), and (Ra, Open) or (Open, =
Ra).
>=20
> In _tcpm_cc_change(), case TOGGLING only transitions out of TOGGLING
> for source (Rd), sink (Rp), audio accessory (Ra+Ra), and debug accessory
> (Rd+Rd / Rp+Rp) states. (Ra, Open) and (Open, Ra) fall through with no
> state change and no call to tcpm_start_toggling(). Because the TCPC has
> already exited hardware toggling, the port remains stuck presenting
> static Rp: PD chargers never see Rd and never source VBUS, and
> [ ... ]
> Apple USB-C PD chargers over e-marked C-to-C cables.
>=20
> Fixes: f0690a25a140 ("staging: typec: USB Type-C Port Manager (tcpm)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130222659.3728=
6-1-iasnezhkov@gmail.com?part=3D1
