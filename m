Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338914;
	b=rwY3szZeuVNZW9fTcqHNQKuoS+l1yElHQiz7cfcw1pjM8r0ydcK5eUPYBbI2xM3CgFYW
	 iNBylOvK7lrFx5cqiovQ82GSNZU05f13ORWG56sYwKClIK+fKWQ83DGj+7Y+5MprHKt6i
	 n+4RHztyTgofv0JG0N8G19bDMhR5wZZUWSi7ai7Qch1vyawTjUTzDNoRzt0cxQzXLTA8T
	 DDyrE8ZLWwAcKp1VC6M/eCgYkGMa6raZ6w75HZ0ZeMMgPJaz05yU81MkZPrmLgp9fPVwx
	 YDoCjLKhkrAaeN2jzQpRH3dMuiquA/mhWKBAEN3F6qMHzNDlIOmdttExhTUqCgt/GYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=031nsGRV4n0D6nkx8QA4rOYksk+ven/ciNmaC59c3+M=;
	b=xEmAl2h4r3z8BmS7EMTFn84pTdNiF1zKSVPp7qh8XMQqyQwYAfAQIkzl5aloiJrhw4wG
	 9N581U4gIm+k/6vF6y/O1cgYDC8xLOmVX/dv6GjD+DVOn0ks5WK+lHELoPmupTHXnDvXo
	 VebiuqoInldm57xtD5oXrpX6sxZUJMcerzlmWPt4uJUeN1Pwd21/dwrFYeP/3dh1F7Uw9
	 MDxlKsHg/4T54OsGLDogT0l4ni6cJCdmfD11bIb/egJo9k1FrmdpS7ybcvsJTqJtdQ228
	 qDPIIaCktIKYhMMyaMYukKldJfwisYlaIYQOFGdJXm6xNTUtClz9LjH25EwTG+eT8rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EQ/16F9J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED0D606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 23:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ/16F9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BA81F000C2;
	Thu,  3 Dec 2026 23:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796338914;
	bh=031nsGRV4n0D6nkx8QA4rOYksk+ven/ciNmaC59c3+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQ/16F9JmFe104RSbmiGJtNse56kX9O60H3MbeKpFWrilWI7UrY+ZJs8Ow2kKgXTA
	 SgWfwRTS3hoUjtSftRVkRZbmSlBQHf3YfWtljpIR01HE5C+ml5grhcunvUKMqmLDAM
	 5sYX7JjUX0Nrvdl4FaODW8sOmYnCIy7x5vj3UqBuv48JysiOmVSgzoRk9o/OTTzB5m
	 Fz3kcIAONiuCB1NvZGicKcHGJbpvk+u7vIQl9dtKR1I3e8thePgY/m/DnqnV04ibkA
	 dXNh45rd8R/g2edXTxvQA9KV/U29ImDOkv/9skd0RVCKkJM3nPX0b3HcQ1D2TgFpJ5
	 GqICPjo6RGTOA==
Message-ID: <sashiko-outbox-248769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is
 registered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Davis" <mattedavis@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203224544.3225503-1-mattedavis@google.com>
References: <20261203224544.3225503-1-mattedavis@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 23:01:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
> driver sets drvdata or finishes cros_ec_register(). Defer probe until
> the parent EC device is registered instead of failing with -ENODEV.
>=20
> Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and A=
CPI definitions")
> Signed-off-by: Matt Davis <mattedavis@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203224544.3225=
503-1-mattedavis@google.com?part=3D1
