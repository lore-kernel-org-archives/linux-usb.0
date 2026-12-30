Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613796;
	b=4tiGRh8YkJwqT9Zkh4/kUDNNBaiqVG4w4sIzfsgx8mSpTkd0ihSY/3ozFrWyiKHvEnJr
	 q20xfZH2V7mTtetLRc0pKsiP//v0rVRrAIfK52tRaTeEtDurgF4RhR2JA5VrIS+k40EVb
	 yKxZu/8M3shHwO7yWao3ulKTcFtqNkMIVAgImn6GmkwrGZf94L0ZzKB/Oy/4r7zcYyHA5
	 eFvifNsYucdh1fQJ7U690KSVrhfz8fPLkxxEpGypbNmFCNDNxCynWkk2qOdhrspQYA7Xe
	 cYcnGQJCF6qmxkUIk1VR9BeDsUkmfOc2Tv7B3jIMBn1QhpZ8niqVCpHd7GhPFTHUJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JduVJ7Mdb8+9szPSIHGCgQrgtV4haNfKtubbXLL8pfs=;
	b=oOoGDZTZ16PpR0FqAe0V5BV57TUnXPiekBF7rj0E4bL1zyBvMja1EMJpYj2lUbdL2rhv
	 Kj9Mc9AddVm9/o85LwxCS0VrgzwGMlxMkie5RGne3aa19r2WeRX8BHui4mPUqti+NUMAB
	 oGI47RbnYSRCH41BYXDAB2Ls+LLxcJeu7NrxdALzG6wxDix3qi3hyUrQrxjXzwVFpNU+z
	 mbDnvs/kSkZ/eOJwjyABiF9El4Nqi9zW6B5uoNU/0pTz0l9WhLL0RztAl8PpRvb9KQaGg
	 uDMz59aj685K0Xyqy2qUYFlHm2kDDrSBdkD2crXdBdW+q4d/x/RW7AEfLytPOmQFp9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X+iH/WMm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31D6606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+iH/WMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3EA1F000D9;
	Wed, 30 Dec 2026 06:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613795;
	bh=JduVJ7Mdb8+9szPSIHGCgQrgtV4haNfKtubbXLL8pfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+iH/WMmlYF7Q6XT7wPWkryg8jDC7F+IVTD3cF1IpmLyrCDA/tNCK024PQoRtK+vP
	 EBK+Zbc+rk5u4SkphkvH2kUJ2H1ONeJTfrG3WyP1pANMBcmmjHyWQ9mQXoWn5rvMu1
	 XtQBJ8FqR1wYedVcZ09X6WMmbiKZtuPLq8peDrCRafQR7hYIS6HiWZ9MI+d0c5NAnh
	 EqVUEpvoqZw9FD6xK8HiR/mO//b/n/vJjK2CVqCdEqggqqmaSCaGAEKzpMtYwP0gP4
	 bca0SAC7DgZTizug/zV8DDflk30x1bnpUJv7pLrdJu2NtGQrtMgC4KCMblH4SEppeZ
	 VKRprz1y1vHLg==
Message-ID: <sashiko-outbox-292396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: xhci: dbc: remove sysfs groups before stopping
 DbC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230064407.1395592-1-0xbeac@gmail.com>
References: <20261230064407.1395592-1-0xbeac@gmail.com>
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
Date: Wed, 30 Dec 2026 06:56:34 +0000

> xhci_dbc_remove() stops DbC and drops dbc->enable_mutex before removing
> the sysfs attribute groups.  A concurrent write to the "dbc" sysfs file
> can acquire enable_mutex and call xhci_dbc_start() before
> sysfs_remove_groups() runs, re-enabling hardware and re-queuing
> dbc->event_work right before kfree(dbc).
>=20
> In addition, dbc_poll_interval_ms_store() modifies dbc->poll_interval and
> unconditionally schedules dbc->event_work without holding enable_mutex or
> checking dbc->state.  When DbC is already in DS_DISABLED, xhci_dbc_stop()
> returns early without cancelling event_work, leaving the work item active
> across kfree(dbc).
>=20
> Remove dbc_dev_groups before acquiring enable_mutex and calling
> xhci_dbc_stop() in xhci_dbc_remove(), and serialize
> dbc_poll_interval_ms_store() with enable_mutex while checking dbc->state
> under dbc->lock so it only schedules event_work while DbC is enabled.
>=20
> Fixes: 534675942e90 ("xhci: dbc: refactor xhci_dbc_init()")
> Fixes: de3edd47a18f ("xhci: dbc: Allow users to modify DbC poll interval =
via sysfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064407.1395=
592-1-0xbeac@gmail.com?part=3D1
