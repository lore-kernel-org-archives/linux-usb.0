Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297712;
	b=jyJ9g2kxQyp6PXWA6nOwRjmSDTEYIlkW70y4byTdpAhkag7G2VFdC+5Mms0ghkLJqRLN
	 WLMS/tVvgYNRrXnXq1eSdf3zTHjjoJzGErx5MdkmkjOU+NlCfIp0Tx30pu1NMJOn4ZTAF
	 46O5RkYuojymvFWoWG5lLnAmSWcmT/fTmnn9vvHzzrIzQq78IodCtk5CGQ+hSuB+xwHGJ
	 f5ilu3Rsadm2KN103W+X15hmz+qkYzh8N7wasOz8ABij03P4O0rKF1x/WSblpefmoCl4W
	 eEq3YTnLEw2ErLtOcbiDF5wsJ969xxb5Ti/bH2ADgrYCF+viVSMgmYcQJ8zHBXqOH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e+LQY5FjHN4mQNBjkwV7zSqoY2PUkuXgrcJHiT22i+A=;
	b=FBRwfhfEvRWNsV84iArpZP8+3oLIEAa/J8weEEkION2PracRpnw9ja8IhtABQHxt1WGd
	 +iv3R57zz7/1UKXD/4ntdY5dcwpmQcTXHMQqT1Jvs12oa5RRVj7b3PKJSFjCOQBT9IbdT
	 e54eC1r3nG8vjKznE8xP/pLA6V63/cVCU37VgK5y38P+RPIdeX+a4pXB7LLwcEac8AyFf
	 uVRz7EWajuyy5oPQJMatNqKo72EAvMIlHFP1jin3s1EjiUUXK2dF4CnehtDx5pRUmvUft
	 HF0MEbcIcIVZ78bc0GqrOXMB5/mhtNg7SYXOIWQ67k3CN4ayfoYK4iryNgtfeN7ZJ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzsO05Yx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00AF606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 15:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzsO05Yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACE51F000D9;
	Sat, 26 Dec 2026 15:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798297712;
	bh=e+LQY5FjHN4mQNBjkwV7zSqoY2PUkuXgrcJHiT22i+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HzsO05Yxv0TGeMDlnkjd+Dmw61oBxE4H793j86Ercu6U0GbXe5YWzFQbNd2s0Ro1g
	 YmNoH6z6OiHQqj1hx38plV+7at98l+EDytOVpNWzNaSnGXCE4ke3pcChIHc6QfkUti
	 esvdeqHTN/JysFs/CKLRBfvDY7RdS/di7a+XJDoYIUI7Id2LHPOxglNL+bUsOaZA9J
	 ItxxZ2B3m9SAkj8g9W4plfzBIK6g1VRnL9fKoT92ul9gyqdWmkdPfTLpoE5cbM0yMU
	 kzM4XN3HQUpJjpOuhABN9MdsaOQeRt1aw7+BiKugxUKwZfRN1C8rgMWXbTag60klxy
	 n5KNAlmsYlu1g==
Message-ID: <sashiko-outbox-289056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: cdns2: use 32-bit write to disable ep_ien in
 cdns2_quiesce()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226145912.1347188-1-yongchao.wu@autochips.com>
References: <20261226145912.1347188-1-yongchao.wu@autochips.com>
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
Date: Sat, 26 Dec 2026 15:08:32 +0000

> ep_ien is a 32-bit register where bits 0-15 control OUT endpoints and
> bits 16-31 control IN endpoints. A 16-bit writew() in cdns2_quiesce()
> leaves IN endpoint interrupts enabled on disconnect or UDC stop.
>=20
> Use writel() to clear the full 32-bit register, matching the rest of
> the driver.
>=20
> Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226145912.1347=
188-1-yongchao.wu@autochips.com?part=3D1
