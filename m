Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878057;
	b=Mh/7M6gcmxMFAxUeH/p2qk0TyRFqorJnq+K3X6lC+COaFXYWIysnFJqZQcKKY540b5Oe
	 HWfJYDprVayBUUEDD4LcVX+kIXKsmNMivMDqwp8YBj2uIE1sVTHcr4b5Lkh0EL0KZF1aI
	 TvP88kkQPyKv6bMNvTEJmMk/gsAm/SmsNNLVjlPezUXMs8gfQ3C2nECK747t6OZ2D+3Ai
	 FWH5Rv6yibdW+rjSN+PX5WdL2VrVQO5hmcpIqdBdggzAPu3pNpA2M+TdZGMBunYiZR9Ma
	 FKzIRL0xZJHbit+Y/OCSb9MB6njJCbyJG1sunXELJ9sO9W1bZI5gPtmVLQTr+mXhlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hjqs284HwpK6ec4/XNWA7+lLRh5k5hv/rSOtb4NIBT4=;
	b=iGcHOMbbvGEr99PfsbGbTPwrnf7AoPXYgwpsELYe772HAPt9p92mRhjceg/nr5hGETZ1
	 91JIzEggTHplDnc5+SoZQO0Er9n9GqqMfFiujoiFbgjJyZFkpvbjqns0knqdg4YOqBaSU
	 ElqcnQWPt9MH+wuMH18jqNNEGyDgnuxfUKnIEmPWMomP7kqbgqzTMKu7yEyQlUnGs7TND
	 8wS4g0zvy4aixhzUEJM9qc6BDciEdk28pmGj1ZEGa5gMBHkHwEzrvAqEHPpmie9eeAuz3
	 TWZVjbSMMCc4PElTZxaWtyctMVDgGqCtyCPC/vseXr+PbDoxiyZGrWzgJX5AJx7IlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3VjdTzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3EA6072076
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3VjdTzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836661F000D9;
	Mon, 21 Dec 2026 18:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878056;
	bh=hjqs284HwpK6ec4/XNWA7+lLRh5k5hv/rSOtb4NIBT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3VjdTzlnz5tBxrZwKbLlSMlFNNvTXt2RHMMQqfQKwWfEo9B1RxGH2sfwLzpxl3kG
	 Zz8xY+9rZIPxedtMCEDRH1Amq4tn/tNuWeoh70uTiJc8QYfyUW/K9zap9z6fdrHOpF
	 mBVr952CQW7Duqz79mLFynB4jMaNzu8Rt4G5SoRnt1w8fc14wo3f1WaoqWAvjcd50Z
	 M6KLNL5POXBK3Rfr30LKcVFL4TdTm8xVE60gLS7uqdaox/ju0IjTDZIEkOlA9IcSpD
	 wmJ4a+7krc5IinfipZKbPISoivcXGxCYHoVDsWZXSfntRmjwaurm+1jpfulgPtMPSp
	 v+WafuXJkKWxA==
Message-ID: <sashiko-outbox-282471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] thunderbolt: Do not WARN about already
 disabled interrupt on polled rings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-472-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-472-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:34:16 +0000

> From: Mika Westerberg <mika.westerberg@linux.intel.com>
>=20
> [ Upstream commit ea958a19076769ed2bc82efccc0168819e437d57 ]
>=20
> With ->start_poll it is possible that the ring is actually already
> disabled before tb_ring_stop() is called. This is expected behaviour so
> there is no point warning about that.
>=20
> Assisted-by: LLM
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-472-sashal@kernel.org?part=3D1
