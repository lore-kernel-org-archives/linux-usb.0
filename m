Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595547;
	b=UPcRDThXzQTzyZbWKIFk94+pkStUT3GvnS6AyohMby2mYAj9/HHkZUCCbMXbFpxY6Wev
	 jWidoOhFbRf+vu/mMZCWTRy36aiDJynlHU7dmrOpRsL6YE0kpLpjulrUa1RTA+PCzrkts
	 o1TEJbSq7jdZ8lQNvcV+rUdM1tLvBS1scAkaO0zX1B0/NfFBCb50jaaY1NtSbXyYvG0ZM
	 5aKJJTmrhyWbGCyRYBQNcK0VasIMhNI+cHFgfYmhdxFRiGWPmCd69vUJLkOidixnaa0X4
	 TGZg8TMLon4cOhOsTteaciH2lKQR48uiUR7n9VwFS1OpWrH1TpR9dGpCcaMFlm4r+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5qNZwzarhDERRIfrtHnb9yyimtYQ5A7FsVnsWgnIaHg=;
	b=HKNMMID0mhPyZtw2HW+iOnsO29oN95E8uws/+MADjyqjWB7rkYyu5ndWlTByw3zftp+b
	 5U8yJUFaqHzBjHyS0FxwvzaX4wfbaAsa3O9c0ab7qQS8zoHEYfFhrsBcoUvIc19kIoZPF
	 OmhpivEBHoJMHJaEtCYl1D0YOP290hWgFwGIZ/zVKkk+LVc5zvhuTvHHlMW4U1Sjd+rdH
	 2q5Nr/Gwh6RZ7h1F2qQaF0/mT8sEL+co0g2qwc45liauK9Y8DzgpM9yFZq4HoFD/qc4Xh
	 1MLQAhXq4ewbq3/mtaKRKt1lqWHAx+qy9xG49c/xeLg6G5pr38XQnjzNmqSYdSrWGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuPibMkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9164606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 22:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuPibMkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC5F1F0093B;
	Sun,  6 Dec 2026 22:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796595547;
	bh=5qNZwzarhDERRIfrtHnb9yyimtYQ5A7FsVnsWgnIaHg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JuPibMkboKo6l9Cw18DNJt8shKCBDDWrT+z2oYNQwv3oAoa2pcISBVMBrApkI/rCm
	 LCerbvs61OzlTuy5OBt5EmpTVQgcyDljn3qpJnDaduDMyYVda9IKd5HP8HmqXi3lKF
	 yhyGjmuAUpnfQ6A+ed6qTYeHfRrTC9bmjhAPUyU36g1rZ8os7vPYqAKrgm2OyKBHVH
	 4TwD/p6LqJKo4+YFf0qKpRTzhp057Sf2WDi/q22JcvBmgdTXkv0aayaQkV0Cx+nHgm
	 yALmNgH6/eAvj3fIXRBqhYCSgkNt2OAQxwCylhqe+ZziQf8FnIorU+aLBc/hZ0tJbd
	 XMJQ/prjZCoUg==
Message-ID: <sashiko-outbox-252952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net: usb: replace GPLv2 license headers with
 SPDX-License-Identifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261206221614.307652-1-enelsonmoore@gmail.com>
References: <20261206221614.307652-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:19:06 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> A few files in drivers/net/usb contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>=20
> These changes were largely scripted.
>=20
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206221614.3076=
52-1-enelsonmoore@gmail.com?part=3D1
