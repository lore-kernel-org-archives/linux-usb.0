Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879091;
	b=d8SXOfR8Ox8uGAL/USZRmBsgQGKR4cOjxPZA1E9J3eIg5RQ7P78wmIvUL6QwV8snOhRh
	 JJX7raUacJ2iXpkP7crC1S5Ma/esg8bXd34WMDBx60wjs1w3Bu3145sHnBOwHoADlsleT
	 1HfHRoiXcHlktzBE8fhFhXd3MDGLLucqWyOuov0UwQ+HuYEoOhoE9YCZ71K3Qnh8SRTnZ
	 WAeNWTbF+LycPclX5qpw9PmiFn2gQIfW95/0jkfMPLPLKWG9QwMwc4Z071SqU/Ts2jUxy
	 P4CZwdMx00PzwuggOt5RV+mHovCyn7WMBDoyILIxozhXF2j00jv8TMSvY63n4cbpdxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4H1jMWtULRw8UN+yUV94uU8FFwOQGxOBd5lTmJm/oZc=;
	b=te5e5SNvaHGytei4KnLexg1MKxacPRvRHV+8IaplBFn9vL2c/rMIIKAIQ/mNFIdDJjU9
	 rIMfmb9tJMECoZOUjFkdUZsmPAadr58EUbXrIxcrghMO6XMWSX8U8/Z3AKze7J6kYSrLc
	 2SvqgXmQqO2Eb66vuIdeKYObD6gPLsKPck/2StOW8gGNLJgLgecenLKKLFXLK2P/89OX6
	 JNBfRcdJfxkmM4KdBlEJ9cqSgq/RHETDKiRAvzsaunnzicVrOu9mRsYRGm/0Sd8MlURgK
	 e3Y4ZCTx2ScJnF8Od1i5q/Wgw/r09RkGKVZtjN8keliQjPCQEVoS793vfYuQICceGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdlAE51h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8821D606AB29
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdlAE51h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07D551F000E4;
	Mon, 21 Dec 2026 18:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879091;
	bh=4H1jMWtULRw8UN+yUV94uU8FFwOQGxOBd5lTmJm/oZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GdlAE51hk7jMP8eviJmiPuqHdYdzFlN2ktkpVqLfU6e6rhivlWcfmOuJtgMC3e6pE
	 Jw/UWFLU5IRX9eahf5Jf9me8ITMSRJofIJrnO8H8A1UpIOvUbw01cvOM7KNdYm1h/O
	 4Z+17J1ba76CS4O9l0jz7FdU+z5yQNY27hIF+nNjsP4lJoa1qibQvQc18JWnNSuZw4
	 skni36vXRdaLEyXr1BSHiyIdSD+CcsICZuWjyZ/+N5VgwK89mJbPbWXOfO+bOpdnBw
	 QsfC7sY9ZCne38xK+vg4KdyHTNQlZ/wXqxoSY8wTFPBRH2JZNf3Me54QA+FxqM0chW
	 wFGeJfZsCg2mw==
Message-ID: <sashiko-outbox-282588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] HID: hiddev: set report-init policy
 before device registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-612-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-612-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:51:30 +0000

> From: Yousef Alhouseen <alhouseenyousef@gmail.com>
>=20
> [ Upstream commit 45c8ab60f8b8cbea46e8717ec548b41c0096c951 ]
>=20
> usb_register_dev() publishes the hiddev character device before
> hiddev_connect() initializes the report policy. A process that opens the
> new node immediately can issue a usage ioctl while initialized is still
> false and trigger usbhid_init_reports(), bypassing
> HID_QUIRK_NO_INIT_REPORTS.
>=20
> Set initialized before registering the character device so every opener
> observes the quirk-selected policy.
>=20
> Signed-off-by: Yousef Alhouseen <alhouseenyousef@gmail.com>
> Signed-off-by: Jiri Kosina <jkosina@suse.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-612-sashal@kernel.org?part=3D1
