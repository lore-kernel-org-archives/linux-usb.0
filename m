Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233342;
	b=VgBBvKFtipY7MQRUwFj6efHFI5qj+GgpkViCNShiNOtKCYegj3nd3YbO85Yrd2KvchX+
	 fabX3qBXJjYYua87dY4yWGO04857KXSDdSr0Zr0hyOopyFtToVFrjpXCF1wQNvrlu/hzz
	 jH7+OWgreImaFFnW/xJu51C9kj3NoJ0bQGQ6es2K5ulh1yQUrA3eRo6MwL5VPD56Hihov
	 MRKCHaIEuBWMCBloXengBhZ3bPqwpoOz7atKzzfzIQCLm9CvdCfKUfsGSw8i2RLD8Y8gV
	 PETGP1SIzFtZzHcvJnLa3aPgdkm1BYWasIZ+LbLOoS6ZGR4fjM8gHhLjF6WP96XBiJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Np15mfR3xJbPMLP+758IVxKyW9CqFNOhRZ4LXV67MEA=;
	b=KfEjW4UDb5KxYnEUb8sHVefeztXcPe3T69gU5rcS2nqmc/e5lY2vyCimpEwsbKhF1NA7
	 TTOH8CwKXChsrdzx3hUK6w62ZRL12+V5hSUOxCaniXW5IzyfXoyy8q4mdJ+O3m4FizogQ
	 l/Lowz3MVmTDnbsf/B+rUFBzPK8cK+lTG+MSB93G0TwHQBbcptQIRgInbvIQIAPo0gHew
	 B2gOyIkVnLOS7cGxiK/edIARXRmrnfITugOKhft4EiD9kNBscgoDy/LzSEj4+lHjmpvk3
	 S5vMDr1apqsMEa7GkHVZTKrh2sCN4Bxq60yDWzyr9vsnKiQcOLHGMfYfnfK6U0bTMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPOMzjEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780FA606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPOMzjEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E531F000C1;
	Wed,  2 Dec 2026 17:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233342;
	bh=Np15mfR3xJbPMLP+758IVxKyW9CqFNOhRZ4LXV67MEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NPOMzjEY1lG+6Tn6dt+Il6u2of6qocx+JbqMbUlZO5/W4LON+ZLlENvdGcv1yZ+Hb
	 t5uT4aM7h4ZpjHYuSs2f2KYDKD3N7tf/WegJzr0f8ZAlegCKPWppneEPrqTc9U2JXc
	 nop1orC3iVuxwmc9fxu5BDn5ARVoh7hmhwg+neH8HRd9kmQzPhE4KcbeRDdt87FFKi
	 KHuBVMY9+MAblyrwd/FIHYnPkM7kkbPvqgn7Vzl+K81j+R5In37rFtK+HU8LGrkFqq
	 5eQAuW2KGrpW8eKMcWcge3NNvnhSe82VMDOtfvELeZ6A7dgmIdNWh4HplU/XUYaHME
	 iti6khwmLmv0A==
Message-ID: <sashiko-outbox-246368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: rt1719: unregister the partner on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202173436.3634770-1-congnt264@gmail.com>
References: <20261202173436.3634770-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:42:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> typec_unregister_port() does not unregister a partner registered by the
> driver, so rt1719_remove() leaks it. The devm-managed IRQ is also still
> live after remove() returns, and its handler can register a new partner
> on the unregistered port.
>=20
> Disable the IRQ and unregister the partner in remove().
>=20
> Cc: stable@vger.kernel.org
> Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202173436.3634=
770-1-congnt264@gmail.com?part=3D1
