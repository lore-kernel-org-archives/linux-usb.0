Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737214;
	b=C6u7uCeqOoOuFFOjeu8vddgT5096VbO9K3C23mSWCG8lj8g6yUM8WUd4SXfcAEWPa6Dv
	 mN3H3fVz+oQTxg3ccseJ0ypee+zrRd5gVQDqQ2jQyt5uFqCzNHVMh3mhpyi8cloL7Ms2c
	 SuiyXof57w/yIS0PykihOrWhqNDy6dtdQVDB2Iy8JbxMY2x7fUNuoD2tPub36kii/BQkB
	 WuDSOCBjIHmzuT98tlTdpsFp3L4svptabCzsMT/pbsYWxSNVPPb0NvhhwWgOYPx4BXW+Y
	 zujVBmzAG4owmQ4+LccMsDYjLGIXpGBI234/4nHkVqNW5uwFHOLdGdxSeU1qjaaZ8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A7M8pxfxJ2CBOgNcSngXNUFXK3mdjOUePLqJx+yfiIc=;
	b=M4Kso+KWf5/Grb+VsG6uo7e6/71QTpRRTJv5mFbsSwO1KWv8tUhpwVYHWy1DQGZYxeov
	 kst9kMgtLjJ7pOfz8mGoVzLwH39HrqWnGHqJt9J7QHO3ASGS1AMX8oOkwwW3wdG6+ro1n
	 9Bm+Gqcfjj9WnIFt6Q5PSHB9+9F9RmYhonoUvFj0Mv4qFvs/5Y06RbIHT+1M6KedJRNIC
	 GV/ldjIfkOrGWMhKWF3JusogFZp83WafQ42i0Eg8G82Kz6x4VQtZpu5FzV7naaN7ZY7dQ
	 2d3bFyOunUrF+aQwcGGiIzN0BQgTFRM2reUtANco7jHQsh1nYehlwchiZTtJQWqzKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsCCrMv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D786606A336
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 13:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsCCrMv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03BD1F00A04;
	Tue,  8 Dec 2026 13:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737213;
	bh=A7M8pxfxJ2CBOgNcSngXNUFXK3mdjOUePLqJx+yfiIc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fsCCrMv7/9GIQ6VKeQdaBrR5PaJ1nCssAtlOn1ogaktbEJPa3owXpcQoKLgpSZ6Wd
	 Y2gnIG8KWQVVbMVp1pV+goDT2/Ip9JNZaotOV0HWJ/D5esGUqor36DMvG32zVuHonN
	 yJ6fc4B+UggyMtl9++htnNz7Ma+kyqPM/NdlnHz9mSzerK2YTWx7Yw+C1opv3fzrpc
	 juT8DIs19dt779ZEQ1eIduWoF2mo/1C8HGSJQCgCe3r0rk3Lt9aA1ZbfqVdo+i05Qj
	 X0evChcLvtbSf9sBOFJ5olqbbHzDoG0/S6/zn/FNbxWNbXl/rJr/ZMk+hYaOfDGGE9
	 Y6JeAIm4SGEmA==
Message-ID: <sashiko-outbox-256646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_uac2: free feature unit descriptors on
 error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuaibo Sun" <2145290969@qq.com>, linux-usb@vger.kernel.org
In-Reply-To: <tencent_6825E32658DE6A4B2A326DD1F51282108606@qq.com>
References: <tencent_6825E32658DE6A4B2A326DD1F51282108606@qq.com>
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
Date: Tue, 08 Dec 2026 13:40:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_uac2: missing Fixes trailer for afunc_bind()
  error paths
--

commit e3bb3fe9d23fc813e2d59eb8601fc758501dea83
Author: Shuaibo Sun <2145290969@qq.com>

> usb: gadget: f_uac2: free feature unit descriptors on error paths
>
> The six set_ep_max_packet_size_bint() failure paths in afunc_bind() return
> directly, leaking the feature unit descriptors allocated earlier. Jump to
> the existing err_free_fu label instead.
>
> Signed-off-by: Shuaibo Sun <2145290969@qq.com>

[Severity: Low]
This fixes a leak introduced when feature unit descriptors and the
err_free_fu label were added to afunc_bind().  Should this include:

  Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_6825E32658D=
E6A4B2A326DD1F51282108606@qq.com?part=3D1
