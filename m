Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051194;
	b=QdCtrgL/x4t8aLMWqOC8TkwQxadT7RwXsYC20bdca3DD7/lNPyTssIejRqON+G7toZws
	 /s1dV067ZMYMobAHMCr3VIGNaYPvER+l/b7xQstrmvnDXWPrPVccCKUvbWNeXxx6W3Jom
	 Uj1Lw65ayeKqnCnVcv4qNul998YCH2ATM6slCwGRw6RkHgG7VcL7LDL3x1aI+LwTP6h0q
	 QqE10YICcpEdgqaeCUDfnLMrL/Z51JRhJCfrAZUy+pDbPsRuGDiQAIK7MLG8UWeO4h4sq
	 CFmJIba8fQpGCPowfDMA252KyOKCuZa9loakVcoWkj1MWre2cj9EIlp5ZhcmssL+ycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ryouahYd8fd12Syn1RrwaqhmVBlMSmsq9u98GUhJzgU=;
	b=DHI6EOGGb2d6ZkTIGTBXH1ruFFOP7hgA5Axa/Dp+69UNu2VxiFg98rZKn7XlYigDKFAu
	 CLSatYIVVpadOEXm3z521xPgsiNNidfSiskgP/bO6KFYC0UtY9AxytzpQ/3FHSNEUfn7a
	 b6vrbp+sjU90mIp4m3H0lEVglI+ipgwecQ/Kp3qO8WOCBb6ntYOIVVbGbcsb6T1gMyCEl
	 1f3JKeyYEsNg9/HRS5cIC3/D38OsDs2Vg+f66x2Xoh37oyI5N5j0Z7zMGq50DK3D9eSBc
	 s1sbPDZfH8zQME6mDUeRolt33ffXGd7tZE+HxZ1Pye0UGn/CDq45APAhyw5DoeAwcGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opbN6Ujx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0649E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opbN6Ujx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF571F00936;
	Sat, 12 Dec 2026 04:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051193;
	bh=ryouahYd8fd12Syn1RrwaqhmVBlMSmsq9u98GUhJzgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opbN6UjxmQx2h7MQypEZLzt91RJ/U3FNXPCaiCIAxzBtArpXnO4o8Pk3vaUSkzF2w
	 /BcuoSCwneODMqexRAI+rRTgX3vb4wRl9Te25RRyucxNOam8mO3mPClETHwTEwxlid
	 lQrSPAEFVs/J6l5ejooGlXIvBqrZHv5tkillJ7s8aWt2fbRY38WHDwJF5a5YvnbZRY
	 1EpeloNcMzLzDWBuyZ09/jAAxRdKDIrin5FAW8+nhIfb0B2amiGgAawdR2Lor5EkGP
	 S/dzV5uTbL4JsTDD/2qpMxnNAOY6Wmh8eWOo8B2iaFtqZxj3c72hPKrXy1Tgaz/6qY
	 bmjykHp3F2thQ==
Message-ID: <sashiko-outbox-265029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: snps_udc_plat: init drd_work before
 notifier
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212044017.2934115-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044017.2934115-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 04:53:13 +0000

> udc_plat_probe() publishes usbd_connect_notify() on the extcon notifier
> chain with extcon_register_notifier() at
> drivers/usb/gadget/udc/snps_udc_plat.c:169 before INIT_DELAYED_WORK()
> initializes the delayed work that the callback schedules (:183).  The
> order is unchanged on master 07aa4b02beee.  udc comes from
> devm_kzalloc_obj() (:107), so the notifier runs with a zeroed
> udc->drd_work: timer.function =3D=3D NULL, work.func =3D=3D NULL.
>=20
> The notifier takes effect immediately (raw_notifier_chain_register(),
> kernel/notifier.c:507 on master), so an extcon state change arriving
> in that window calls usbd_connect_notify() (snps_udc_plat.c:95, the
> same line on v7.3 and master), which runs schedule_delayed_work() on
> the uninitialized delayed work.  That trips
> WARN_ON_ONCE(timer->function !=3D delayed_work_timer_fn) in
> __queue_delayed_work() (:2715 on the 7.4-rc6 tree the trace below
> [ ... ]
> moving it adds no failure path.
>=20
> Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212044017.2934=
115-1-yuanfuxie@stu.pku.edu.cn?part=3D1
