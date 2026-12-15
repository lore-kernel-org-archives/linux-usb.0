Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305945;
	b=YuOmSv77n7N7aCadHbC3r2GUXEXnoYQ46QTUvutNpN55SIrxk3Abq5WYDCCkwyibgq0R
	 VZrrnYdMbt7B4ze8bSesa2gcyFSDFDa0ok0HJ2/WdNmUfNCopvSpQKbCKFI1Ump0RcPeW
	 NBKmmkub4ZaESd2eHlOJpg7ZorSSdKqzXVYhYdZ+wY+u8wHD9wwrKVcKWPZ/YMP6+80t3
	 rDyFP6fqukhTPs7CVTzbBskGmM92drzzcCy9x7Kcr6OCWkYgiXCDAk0YBOcc8OdTVR1B2
	 lYoXq/iMxxvWDPo7enGjc7Gfvga5QNvm76FVLCFrHiKVyXghZElKM7aieOvwG2mSphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FPSDAFh4a5O2Igqwr2azvEoYl/sL3rYXoBaZO0QncQo=;
	b=OfPhxNVLBxT2UHoKmYvRJMQWJTlmSQb3zlQ/KGIgsMClZGt9zeh4+DyyawXJn942Nj52
	 VZLX7IdL/CHnCYfe7KESkDLlSHCiVw73IcQIPBFah1d2sX+Xj+CIH2D+KfxUfmvEHrqZF
	 c0+lFEGfjbUFVYUHX/kTeumHv8VK2lfsAWmpwP7S3FNZBPOQUIDIuTKUTuyCENt8zEhuE
	 zm6wcybauIcU1HliaMtbsaC2YvyO2uGHNZ7LHh5gBYO6by63ktMmNFgQ0bsHF8BiwfJm5
	 JMO+0TNqQwXPJfkdXZk7/XrQneb84LthxpHHwGibXSNuGHKwZA056zXDl57n071VLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl1QRXnn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63139606A32D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl1QRXnn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0C51F00936;
	Tue, 15 Dec 2026 03:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797305945;
	bh=FPSDAFh4a5O2Igqwr2azvEoYl/sL3rYXoBaZO0QncQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bl1QRXnn8WFrLTeYVYickhdM8aaHG4wFWhrj45IeTOkwFa/jAtLPNizVePnjfP0uG
	 sASkBfZJiybqVmPKKmS1vzsiRu3dxBnNka0kZw0FsH2gRak2meXG4HtpVE2Ccm0Uur
	 OWMnCkiID7RCXlH4ZE5iZNTUe9XM2bD58exmNSsDKmlx8Exwv8zXsxq+RzVlXAl0ns
	 XapjFtjGUfRAReNeuHTawSnYENFqFJQmjxw+AyW4ugl/x/DC8YSS0wQdrM2H2bxuID
	 sKthJKmGcop39iaYdh2HwxtsqhHzTbZiAWVcrJWpruqxzpV6fKp5z3h2nyu8r5UMoj
	 NjT871dPaM4FA==
Message-ID: <sashiko-outbox-269934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] r8152: Initialize the tally counters in
 rtl8152_get_ethtool_stats()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
References: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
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
Date: Tue, 15 Dec 2026 03:39:04 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> rtl8152_get_ethtool_stats() ignores the return value of
> generic_ocp_read(), which returns -ENODEV without writing the buffer
> when the device is inaccessible or unplugged. The uninitialized on-stack
> tally is then copied into the statistics returned to user space, leaking
> 64 bytes of kernel stack. Zero-initialize the structure.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 4f1d4d54f99e ("r8152: support dumping the hw counters")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-kbug-l2877=
-v1-1-8c9b8371f041@illinois.edu?part=3D1
