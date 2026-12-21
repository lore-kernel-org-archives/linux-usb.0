Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873968;
	b=vdDi0AtwAqBfpK8Pv0Mf4QjAjw+d77371EWRNBnWlfGAAewD4ktbpBxfG9dpFcvbb68E
	 UkOPdylGfty5eFqbvdUIXiAG1icc8y2lvy8aRACBI0dBCaeGHyf8vmJCsoTBM8ZPwN1AM
	 2HeLXcOvTLQ/LAdjkrjMpa/9eG9l3p4R5PnTbf1AzZsvKbagPhRypZFqlmihbAK/q0QOs
	 bbPEEUksdY39qFK9NxSymyks9vQqgoQmZky35nUltFQWFh4GSGgB4bXYtqbkFThI5mnUa
	 OP9TR3ZRpL414VbvCq3LI5xmNNK9AMcRKnzQsK8NSPgGQ3KAuq4EcOjBFGBmODbsMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NDR4CTT2OMwjNICsIhaMoopRccOuJoC0c65MB7TNjJE=;
	b=k5YG1UZUEF1eIvdYqOgNLbqJA8h66cXH8aYZHEVq+/5eUFajsDBanbegQlwPJk0MNhAg
	 qnfWNAf2QvptQ4KMeZSgI9wgzNX3qaLnQy22QFH3FuxC/DqK8FzRzuj+wcMDHGpkH6UJa
	 dGGiopGOoUG30Aq+NEJYmchaGBORCG0+l2Z6hpIbQHZMqPhlTOI1EGj3CotWBUjYsEM8D
	 3AUIv/gQeLrJTRdeiJNTXgz5hRKLqVsU9D43HKGnev0b5pB5FSDs/A5tUsPIZwKM0fyMZ
	 tWF1KGCExG62QMeonm0WaNOjVGVkfV4PpKmuvvhYElyNjnwADOZFLYKzmGKFgnjOevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRQYA++f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59DB60D1461
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRQYA++f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6879E1F000DD;
	Mon, 21 Dec 2026 17:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873967;
	bh=NDR4CTT2OMwjNICsIhaMoopRccOuJoC0c65MB7TNjJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hRQYA++fga39PtlZ0MNIIUavBcno0pxDQwCdU0pWZmZK2awrZN3Y/K6FESpNnsOD9
	 cdJ0jDwhv+u2LKlwcDXaQqvRzCJuOg3tqxrUf9sgX7OWJvagWGnLDO+Ak3xNQRI1dy
	 r5BLAOIYDl8/DeoAkBAvZkT0Ut8RW5RCBnTuXyToYOUPNSBip+I5t4cLB1pBi4riwf
	 0iNsYeIrBPemdEv3eZifiVdSp/jDPQXZtaZUcwegE93X05RUCo8QkqfmxCxvOffIkL
	 A/+CxIvi7vFSf46E9ih15xSFlpOBekb77sS5zMdV0BKkkbtr57sElh2hvLEJCBGFZV
	 hwZV2NyZaP4Ew==
Message-ID: <sashiko-outbox-282049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] soc: fsl: qe: drop
 GPIOD_FLAGS_BIT_NONEXCLUSIVE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:26:07 +0000

> From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>=20
> [ Upstream commit 31d42d67c6eb66efc058069f426d69abb48ec0dd ]
>=20
> The GPIOD_FLAGS_BIT_NONEXCLUSIVE flag for gpiod_get() is deprecated. For
> actually shared GPIOs, it should be replaced by using the functionality
> provided by gpio-shared-proxy. The Freescale QUICC Engine GPIO driver
> uses it as a workaround to access the GPIO descriptor already requested
> by the caller of qe_pin_request() in order to access the private GPIO
> chip data.
>=20
> As the existing comment itself states, the user already requested this
> GPIO and the only user in tree is the FHCI USB driver which does in fact
> request it, we can safely modify the function to take the *exclusive*
> GPIO descriptor as argument and stop using the deprecated flag.
>=20
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Link: https://lore.kernel.org/r/20260908-usb-fhci-drop-gpio-nonexclusive-=
v1-1-8e405dc67874@oss.qualcomm.com
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1-sashal@kernel.org?part=3D1
