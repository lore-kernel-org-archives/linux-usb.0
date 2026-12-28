Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455253;
	b=W/8sdUqSIBxKWMcILsogqMxdTgu8v7FQGhbKxY9UnPJ5YBydXLUPKML0r5KRofX0ZI3K
	 5soWCJ4wakwqn1h+RkBeey+RjW9JMBNPfIdoUR+mT4mravtHfhuwMZkgcNfrqdEobWr9x
	 kZ9B999WDXzPoRamx5cAbkoBmL+1lqmYpR32iaZrfJzUHcN4oPcPuzfmQKzUP6z0pPQ7h
	 OdflpA2N6Xt8nasZtXAEWY64ZWBcNSVBuByeWI0qCjpRRr5VSWOCt1aKCQRYXSArCo/xV
	 BEQbVttclZgX4PZSPy4zT0vSpN73+CjnMIxYkxoHi/IgUEKpKzwQIZOD+I76TUbN1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HQprqQMB+mCRZlt4CaiDYe3f0H+xY/ewV0hrX+b8sEA=;
	b=LcLm1cZeLifMmJ7WaKd6Tq4Nx10jxiG8mwRUqUA2MLy+Gsckl43U31BO387eJjQNEv+Y
	 vXtjonn+4qQHSXWB3UmWQJ8gI7f06Gz8jd0cEAtBgQxE3HrOl31zbQuZle8W9b4o9aUYr
	 79+Svc907DQGU4istuRxnAh5jXKCjmySbwQnykeGd8Tp0+k9cBJ+h+PwKe+9KOBUnn2LQ
	 xZ+QWfIjK73Ui0NM6R9h0rRmmoO0gIxRhUyWobRLs2HK88wQRsFQDSqD/J0pciHJlIXlk
	 7f2nQqwh5OqH6xdriSFDItIgWE9Eqjn6nlCMBkyq/z3AHpe0dn3w7kaMPwcdBTmQL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABqD9F+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E003C606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABqD9F+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A251F000DE;
	Mon, 28 Dec 2026 10:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455252;
	bh=HQprqQMB+mCRZlt4CaiDYe3f0H+xY/ewV0hrX+b8sEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ABqD9F+gkBTJapy8KZlFq2Ine9uuOSswQDuPNd43wDEnZmSpYyysntd2PfrHGLnM9
	 aRE8+yfxrzou7WoZ6FY5OvPv35c1d2zdlwThzJN1qC7um7bpgZmhqCfGq5T24qpQbm
	 idlNUUuxa3vOEAQNGjQ3oSiO4sWUIR13c9qwRVVb4trEMv0Xre8VYUidwHR838IuRa
	 sJuMOcuRiCIGn+9hQYK0HKafVQtR3lMedebsEuBBG1fuSMKvyryObX7m6nb5q0B6u1
	 zXy1WUcp4FLuJardSdgG3T/vFJH/U+yTvklpBbVKdYJIS7GlKi5M9MkbOv78DA1FTu
	 CBZbfQ02MQalQ==
Message-ID: <sashiko-outbox-290247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: fix use-after-free when registering
 again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-ucsi-unregister-uaf-v1-1-42e75ef806e2@oss.qualcomm.com>
References: <20261228-ucsi-unregister-uaf-v1-1-42e75ef806e2@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 10:54:12 +0000

> ucsi_unregister() frees the connectors, but leaves ucsi->connector and
> ucsi->ntfy set. That's harmless if the instance is destroyed next, but
> ucsi_glink and ucsi_ccg register the same instance again, the former
> each time the ADSP restarts.
>=20
> Until ucsi_init() has set up the new connectors, a connector change
> queues the work of a freed one, and ucsi_unregister() cancels the works
> and unregisters the ports of the freed ones. The latter happens on the
> Qualcomm RB3 Gen 2 if the ADSP stops again before ucsi_init() is done:
>=20
>   ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: error -EIO: PPM init fail=
ed
>   Unable to handle kernel paging request at virtual address 00636f7270657=
400
>   Workqueue: events pmic_glink_ucsi_register [ucsi_glink]
>   Call trace:
>    try_to_grab_pending
>    __cancel_work
>    cancel_work_sync
>    ucsi_unregister
>    pmic_glink_ucsi_register
>=20
> Clear both when unregistering.
>=20
> Fixes: bdc62f2bae8f ("usb: typec: ucsi: Simplified registration and I/O A=
PI")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-ucsi-unreg=
ister-uaf-v1-1-42e75ef806e2@oss.qualcomm.com?part=3D1
