Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707477;
	b=qmr3G5nsaeVG1O7c23I8uu19TD1aZTOQAbggQp1Ocs/383e73GuQdV+9MGVHr9JGwgxw
	 mCoUYvncyL5PqdYK3be0uJ3WgdaNpsPjGjI+qiP/xNwv/8X+gWevETbwOr4omtNoyt2Mj
	 D830mW7GKM3rcx8I+pt7N1hKvJusvbjooXRK+JDxfXZvk9RuSp4Og09taaYQkglNyafL7
	 Cz0WXRUk2QJQUVktPnLaaP+xzCKo4+WmQ3vOQ3xU57gzglCOrmi8rDnapmsgyLxFZM7J1
	 1RtP0xGX12bfywJybk3ihpk7Td4pgGLXDTJjiwtcEl7JoVSjCH6P1qGGxziFONIPq9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AW81ZUuIzafC1f0ipG+II5fuAOJ7UYqpaUVr8oCjFR0=;
	b=tDmblr7ceXRN4rnFLiu0tfOswJIUSL2llNnCXY3OLNWkpi4z1RxxYnyID5FMHmzrEZWO
	 J3ieIrSxe/kvIDHFYQIMsBkYnBDxxzxC553b9CMOdOLeXWJKT+E90b5yMuA9lY69hQqZr
	 IjOWnG85cymnpQ4JtdWaojuBVeRmMrwy/epsX/umjNhKkLO0BjCB1Qr8q7e7EAxIikI+P
	 v5IKt4DE4kqPEbsFs4gWTcrsT9aLkQlTOw6ZHIs89Y73fsUaN8Qv1ND6DEfsokDCJMAdr
	 q9tc1IK959vh6WBm070RotICKRi1J6j20BfYowKf3R91ex7N+XN42WojZnnHL6iWM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtWxN9BJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DAE606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 08:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtWxN9BJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5841F000DA;
	Thu, 31 Dec 2026 08:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707477;
	bh=AW81ZUuIzafC1f0ipG+II5fuAOJ7UYqpaUVr8oCjFR0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DtWxN9BJ3KYGfsA81iPowCiM7fYhaoTcN1jRPiQ+08iGHjLNjQZ7+mmsJF4vGMGna
	 0po2vMwz2Q0Bvnw3fJUSDfrc43DZR4qShPI8DeULopuvUMfkziDaypzqragp2opbhG
	 WAGNPb6hcUiYKCDSpUXW1oTLshSjfl895iG/NPFsl2bfnHwpa3w34t9fXSQcLcBaBJ
	 l5PwppEGWwpyBlhLzj149E6r3XN0oOJ45EApk3cuNwJyURXacn46Amax2EIwpMcfx/
	 OleHAXbzBsNlFwsWtnrZ3BeNy1WA4LZ1r3iV9UEVjHJ8C/jizCitXYozUflerqRNKT
	 F2L7WE2BOYrew==
Message-ID: <sashiko-outbox-293765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: misc: onboard_usb_dev: Avoid duplicated
 onboard_dev_match array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261231085235.63556-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261231085235.63556-2-krzysztof.kozlowski@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 08:57:56 +0000

> The array 'onboard_dev_match' of 'struct of_device_id' is defined in a
> header included by two different units: onboard_usb_dev.c and
> onboard_usb_dev_pdevs.c, which means data is duplicated both on disk and
> memory.  The onboard_usb_dev.c needs compatibles and their match data,
> but onboard_usb_dev_pdevs.c uses only the compatibles, thus the match
> data is wasted memory.
>=20
> Avoid duplication of match data by:
> 1. Moving the match data ('struct onboard_dev_pdata') and
>    'onboard_dev_match' array ('struct of_device_id') to onboard_usb_dev.c.
>=20
> 2. Defining in the shared header a helper macro ONBOARD_DEV_LIST() which
>    will construct the contents of 'of_device_id' array with all the
>    compatibles.
>=20
> [ ... ]
> The replacement of_match_node()->of_device_compatible_match() in
> onboard_usb_dev_pdevs.c is almost equivalent: both iterate under
> raw_spin_lock and the first calls __of_device_is_compatible() anyway.
>=20
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231085235.6355=
6-2-krzysztof.kozlowski@oss.qualcomm.com?part=3D1
