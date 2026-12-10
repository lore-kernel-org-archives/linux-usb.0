Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870985;
	b=ZbKR+W82W4ow5BZrEux1ZqC77Mt3XQacfbbmALIjTdfLwgSHqr9yepiAFq/rgMOQME9+
	 GL2/dt+yfVp15Vs8dKLglxHVDuqZeWhnvQLFP2o90dcD0Euf5EGu3LKPaTQ8xPWZ7zX3Y
	 4VpyqmlvWeUeEbCboJaHG4UMeogCd30vDspexFG2VxpDgivNy3W/c4lKdnmzkrkWbkMTi
	 by0oMZe76GJJ4KWp68qKwatkujVwvQFdyWCIXXZrUVfWNx5JIMBhQOVkN2bVern7sohvk
	 AmO6idI6Je9q1Rc9ny5sIkflsbeqa1UPh89fHPXtuwueZwAFctya1P5gs3lw86sxZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uN5f2kmqqLoIqLFR3dvGL5nZgGqfNBWwexf6Ugtx0IE=;
	b=mNLnYobHFohvThR/+sm2maRqB1jxODxMhDiVUFG67+CbYtZyAguJnNMQCBv6raY+s2jl
	 rDs9INuETliyNf6Qf50VgOdxr7nZEnIAQZL3G5fjCC0KnxFhuxesqrnwcxzUwOxD1Np4m
	 9j7NRcz6k3fkLImQNTcqLxKnNQZ4bJwHpvnM8u+P5GHOsF+Hbvq3fZlwxNI1l33pUKRIP
	 XzakcPj4RO/A03H8MjNmnyZUQC0nlZdOx2yftVqizAEZtf2FEfCNeufY3sObHUGULo86z
	 8zJxsB8O/N9uwC9NNe3ux4aBOylWesoe2yMRPfG98TxgxjlYXXRkZCFGcfOHNOYf8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcX9Q5d6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7927B606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcX9Q5d6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06FE21F0092B;
	Thu, 10 Dec 2026 02:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870985;
	bh=uN5f2kmqqLoIqLFR3dvGL5nZgGqfNBWwexf6Ugtx0IE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AcX9Q5d6FNIYXHZCtrOKiYNIlMEwfezsnWpvMW+e3P/U+hOGdv2GtqpylIpgF1qd0
	 iWuDolJglbnr1BoLjjcpbQfrvwE5P04HCKHDWysWnAMFUZX4vei19C6mcP8lHX01JZ
	 tHwT7XM9AETwP/9HjrDE+u2QrubtQWYMdmUH0kEO6KG3c9BVN0w2M2j4Ap5Cb2Oj3H
	 vD7LnppDvO457sQx4nMPKzdBgl3SS42Hd42fgRA33mtTiRBtWTqLzxqaKHsLzjXhn7
	 +l/D+WYFCUjZUKOduxrWcpFceVUI3jBuemn3qJTgPjg7nZaRzEuYzdOnddzDU/2hoC
	 jMjvngwnjft9g==
Message-ID: <sashiko-outbox-260007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: musb: fix double put of gadget device on setup
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anfernee Cao" <anferneemelokc5@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179687054485.37776.13566322963197580740@gmail.com>
References: <179687054485.37776.13566322963197580740@gmail.com>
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
Date: Thu, 10 Dec 2026 02:49:44 +0000

> musb_gadget_setup() calls usb_add_gadget_udc() and, when that fails,
> calls device_unregister(&musb->g.dev).  But usb_add_gadget_udc() already
> releases the gadget on failure: usb_add_gadget_udc_release() calls
> usb_put_gadget(), i.e. put_device(&gadget->dev), in its error path.
>=20
> The device model documents the same rule in the kerneldoc of
> device_register() (drivers/base/core.c):
>=20
>     NOTE: _Never_ directly free @dev after calling this function, even
>     if it returned an error! Always use put_device() to give up the
>     reference initialized in this function instead.
>=20
> The extra device_unregister() therefore runs device_del() on a device
> that was never added (or was already deleted) and drops the reference a
> second time, causing a refcount underflow.
>=20
> Drop the redundant cleanup and just return the error; the UDC core has
> already released the gadget.
>=20
> This issue was found by manual code inspection.
>=20
> Fixes: 5ed01c640027 ("usb: musb: gadget: let udc-core manage gadget-dev")
> Cc: stable@vger.kernel.org # v3.10+
> Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179687054485.37776.=
13566322963197580740@gmail.com?part=3D1
