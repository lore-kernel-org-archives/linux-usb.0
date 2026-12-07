Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661992;
	b=UTO+CMKncAFfbI2KpKHFknDsmjeSRtkGA7OmGATc0sW07TJXiA90Mi14qQU8JhJuuIdc
	 J5fKWseLO4GEi7TbqYiPJBNXprfVBhDBL7kNJR0j3OeqgReUXhKNCvFuCsY2kp/WAzZUi
	 pnWgOr8KQ22eQTIzXhZfS0q67OkUmHPSwCuOHeTuareOpZSv3CO3uvbwHknM/fmlVGJPT
	 Hf058+Jm7KfMnNJTBzxHLmfcS2JqngpklEM61wLuUPd1o9vKjeTi30Oxelsnk6oTiDH7X
	 qwOYollzcUUMrtuDDEgvfWKRdNhFLXcY/+TeDEihEBFfbI/F2velEBe/2h0onw0gXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rP7erqJmxbJ3KpJc5O3UyXtTW+1s5JyQx65D+Sa/N70=;
	b=dSPlB08vwIPDHiEJ6yeaMhmZm945lg7sV3x2CVwZT40h+bMB8Sj6ufZr1RPKU1O+Y8Ax
	 WuDkf5lXKQUl/Y/hiBJ8/vD3y7e9yIzNimwy0bdh16SVZdgN0G+EOvr4jBzDp9w4QfEnS
	 y3M06Ow2eKilWtEYP0tT/g/DScwSswqlbIhO5ufw/KkVIOyOxLz1LYwhC2DK167xx4yPX
	 nlNh0SeQMLZJcTU1xV2je4dXcs1F/S89Iedim7HPL2stf/nOEO8VqdfsKSAA9ci98v3fE
	 tnSUelLlrNhOxDLv/GbRDKURBIVilI2ahQUvl055ien9ayxsJYkHwWvE6KwGjBrmxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl4CFl8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A711F606A33A
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 16:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl4CFl8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7035E1F00A07;
	Mon,  7 Dec 2026 16:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661992;
	bh=rP7erqJmxbJ3KpJc5O3UyXtTW+1s5JyQx65D+Sa/N70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bl4CFl8sukeSMwudIB9GUazEWvpMJR/JnkTvPfKHfyl5kY8Y7Xg5r6Xd9VH3NR5bR
	 ZGCmwexGDI5pV+DutZZORVLLR/KdlOP5PA+nrD8eGqqriTKDP3D8Z8hBcgz6DTiziO
	 c/qGAN43rj4/7ICfkxH0VYInc3ZTwATj56fSJVpruRQOLIYWegO5q44xETVQgmkbX3
	 ZCRkQcls6d/feaZUyLbROwsq9mA3a9FiwKqvk4ebsB8IIDQFyDcrdBWo5aJMis0lQX
	 kpfrlHAQrgk8CF/lOdlgfOgbRwecf5Yw1guQ+jESKPYrX3v3awcllRODJQib4ZrJzv
	 9mH3tEtzTxwVg==
Message-ID: <sashiko-outbox-254507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: gadget: fsl-udc: allow high-bandwidth isoc
 requests up to mult packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179665830548.1186489.14097977826009512891@gmail.com>
References: <179665830548.1186489.14097977826009512891@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:46:32 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> fsl_ep_enable() accepts a high-bandwidth isochronous descriptor (mult 2
> or 3) and programs mult into the queue head, but ep->ep.maxpacket only
> holds the low 11 bits of wMaxPacketSize. fsl_ep_queue() then rejects
> every isochronous request longer than one packet with -EMSGSIZE, so a
> function cannot queue the full mult * maxpacket payload per microframe
> that the endpoint was configured for.
>=20
> Compare the request length with maxpacket times the mult taken from
> the endpoint descriptor. For endpoints without extra transactions mult
> is 1 and nothing changes.
>=20
> Fixes: b504882da539 ("USB: add Freescale high-speed USB SOC device contro=
ller driver")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179665830548.118648=
9.14097977826009512891@gmail.com?part=3D1
