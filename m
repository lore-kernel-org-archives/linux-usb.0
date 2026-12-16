Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429480;
	b=cXTQog5jUiOXIcoiz7RmyU1yHahOh3rYdKzo8YZrqLaUIaFzGtKtY6S2FVZHwDxCwtbv
	 joSwp8t8z/ksAWa7DRcD4e9esq7ULAHPECl2kk3dPNG9U3uFWeiOPmRNXksm+sA+EbNxU
	 rfKU+cuG/4wsI14Zgbq5bgpPOcfhSckVO8akGKVS0dow/Vqcbj3GV5efaAcnyJiQq6mG3
	 zDoZ2gFRicRENjwa9sTiqTYvgqwPMVB/ZKUe8I86KFK9tbojPJMJrq+omBRSh6pKOvtSe
	 hP3IKb4y6lV/HQQY3wlQhqiirHhV0G7alWgLi+cTFQI2f5o4TivbtZqu2QqHmtzIYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u3MZVdbAy/BKh7EGMZ2a1ZDVFD25RRkwlLIjWiAZF6Y=;
	b=YBeaqsEHON2t958568hyQi0rlju/6tcW8HhpzvTQhOBj2mNhSpQMwBUS9K1vFyzlVS4Z
	 KrZ47vlrTmQS/7y0f+HtqwZfb8eYbd+u2f6fHJOsthQBVVNx6VwPBts/DxS48Zisq+CQU
	 Hx9wAC49gyc1WDoxEA6nBCLUXOtYazivBuPUG4SKVQ7ZuBNLeL+ICyiE8Cy9Sr4zMFIuO
	 7l67IEzRYu7F3Zz6Kq6e1xgipBfsO0ATsLg2AHuM93UmepA8v+3T5It06PcnXAlZRPdwx
	 +dqJ6koPOpECQfmZkBn9n137rT+4qaoqY6AUOnQm4RiT+1wUaxZxG3qz2uc7dn7me6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDIuZnL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0510606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 13:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDIuZnL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61C8C1F01562;
	Wed, 16 Dec 2026 13:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429480;
	bh=u3MZVdbAy/BKh7EGMZ2a1ZDVFD25RRkwlLIjWiAZF6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDIuZnL1EtyIEVTusGvZjzrPA3mVrnJgi2VbdFR+IPtQ/kGdk/N711tmOUouy/hfv
	 oXfOqtll41SYfwIVxLLdqXPlyxBFnzH7PIeXb+VfttL/0yr3ZIFo30j9oNXpTK9zes
	 bieGpSvlc0PgWpMZwSc/OOhzfzUcIH42oUd1w5x/VIpb/48TV22aQKY5fyqL5BnCER
	 WD+pcECA3R7IhKzlMzaPBOhp8dDKcoDnILAVSQgtH4Q6dFwrv31wTF3h9PGQXlkkZE
	 jsYtr/5xtw4JY/pUYx2PvOBgdlwghZIporli0Nt1iZGvw29fG8pCczfXVlq3oI7BBr
	 q5Kp2G+eCYoIQ==
Message-ID: <sashiko-outbox-273129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: core: Drop wireless status interface ref when work
 is pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
References: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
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
Date: Wed, 16 Dec 2026 13:57:59 +0000

> usb_set_wireless_status() takes an interface reference for each status
> change, but schedule_work() can decline to queue another instance when
> the status update work is already pending. In that case, the pending
> work drops only its own reference and the new one leaks.
>=20
> Drop the newly acquired reference when schedule_work() returns false.
> The status field is still updated for the pending worker to observe.
>=20
> An x86_64 QEMU KUnit test forced the no-new-work result and measured
> the interface reference count. It remained at two before this change
> and returned to one after it.
>=20
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>=20
> Fixes: 0a4db185f078 ("USB: core: Add API to change the wireless_status")
>=20
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/WTKHedupn2XvH39cPMq=
kyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEK=
FbgDFZFdAFFPQ=3D@proton.me?part=3D1
