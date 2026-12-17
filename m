Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467573;
	b=TBSwfVdZwO3xHWiFoNouzqSBc8lHfgDdwORJ1lC//9olRjYbWC6fQVECw7Kz9iShSMEP
	 Bwh6NqBgjtc+LrfxebswwhoDLC9zwIhuA0qBmA4/qcdFfLwUxUYsFheUeQIQHLlNh79Sb
	 uTo0ca0im8Z2th4whhmj8dBoqTd8WzdCmDI3TwNy/0vY0xDRbugQ77aHyazv/T/gIMAV7
	 Jug4SQUvk+OMK3QA1GT65+dbqvkB11RvjoYgJ76PVUfL4Ra0X4XMltiBDKnRRTzfpiNZS
	 9E7i6pIINcJFinpvIFVre/OMgy29QVu2nY7ItO+7PtILrN5WvTtvWETT8cglhK/W/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XN1ja/yOFhVcl8lt5cQXFO1fpR2Mi0LbKNkILtZYB1E=;
	b=QsRe8NPN01buIAf11Yz/4koKJKqD4vgCOmaafQw0DUvkZUIxyEn5wwSFF78eubxi4iya
	 itTJ7j9UEZ5L5y30r/8INMqr2Rnl7qDUI4k9r12Q3fuFjIoxFRZ4eArbOUySBZi8j9yMx
	 GotRXPeY3p1tTLf9dGodvQfmIQju3ywPNSnM0np/nCdnbRsdWEbWMh06BOe5TwOdCcEnO
	 2pUGBLEO8rLEGr+dwhfkMbVKc5PBta9Dz/2hSPebZZ1VEm9WH/X2VIS7s5c0j8shnH2m1
	 XrnKVo5VkZaaSq06sK8D9ihg5D6LJXdXqiv4La6L/HqGr547Shk5UiShefM5msvXPoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AuF9nD/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F805606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuF9nD/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B811D1F00936;
	Thu, 17 Dec 2026 00:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467572;
	bh=XN1ja/yOFhVcl8lt5cQXFO1fpR2Mi0LbKNkILtZYB1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AuF9nD/kfKNDtzJfrOiRt5Be5RITgXEV5zyBCNn4qEx9omdnZCHKdpycrNPHBVbQt
	 hQI0YGAtxDiCpoQx3oxCqrRsFJbIUXcUuMD6GYBVWr2VsWkKULIEU39USeZjkpUVvc
	 iOx6uSK85eCOgKoG6xxKzfD+VmXX2E0rovL159DBNP0WIYcfw/ubl7xETYZdlflWiI
	 TKcZGflKmHE6X896N+6H0C7qP8iaVs/eLgVvC1GOMi32oSGvrPr1wLUER1ipVSXHF6
	 AEK3GEjNXVOuRlJMwoYItZmdzxh1z7a7OXicME66BIgoz+40oLT4AzFmAQTYlhGvtc
	 dOUtajJRRRgNw==
Message-ID: <sashiko-outbox-274261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Virag" <virag.david003@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217002944.2283070-1-virag.david003@gmail.com>
References: <20261217002944.2283070-1-virag.david003@gmail.com>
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
Date: Thu, 17 Dec 2026 00:32:52 +0000

> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002944.2283=
070-1-virag.david003@gmail.com?part=3D1
