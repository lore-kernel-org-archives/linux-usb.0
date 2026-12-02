Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237492;
	b=WW+9harWe7eoDAncwG1nPJZMFI+Gfx5/XXw6YZbj+38vtN5dbA+v/0gx+o7Hwy3WTva3
	 nQLo/3XNw9zuaxH/g5FqZRjkk1cKKgxASe3DMxH6Qjwxj4EO8EIFb+Kb/15ippl6FhqkP
	 cxQfzTTarikzCq6liGTUMS+3cWN0F113w6bihe/R7jJwswR8QyUdx/IMI6ahPV8bfcqDS
	 3iAM2Q4o+vkogv7wRUZGY4Ly7yjgvBkQV3Ss2jO7Tuz6ZncfuXb3+bIMGK4KJDk8v0dw/
	 1i4nq8WNVXSyyUV58HihEVMHu4Tj8KmZYul3IyhBS8B/I5V2BsFwJA+2gP/86IZySxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jrAO6cSs14yq5u+KTe+sWPlvGM8EYX6BgVITzYi5QNk=;
	b=PxEEr9g+VEFFNuS8TxAYgoROLEMh+jFsdgsFe78Lj26alofepqtWTwbrzkUAxnI58RQr
	 F0eMfONNXILKc/Gpd4ndLQuewFtvZTHzHeGVsl/FxA3MUwPN0esAkkKYhEnO+uwt0bAny
	 Cj0CUSRSkYDiU1Yu2zFs/9jGWE4KVeoKI/YLjcn8y65DfVSJcbmdgLrIloF7nl+EEsI9f
	 ij47x2jH9AjU6HGVgVsgWl24/2Hg1s/OOnrADoWpY/d2ePH69RAElW618b2v66Fp6jrW4
	 OxKrs08Q4nRcLf+15yINebGCXelQSefCFHDwR5uefy76DkmLkYQF0wiTc3t1H/VuDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buhH2UDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE544606A680
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 18:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buhH2UDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD171F000C1;
	Wed,  2 Dec 2026 18:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237492;
	bh=jrAO6cSs14yq5u+KTe+sWPlvGM8EYX6BgVITzYi5QNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=buhH2UDj7daVwFBIIr/BNksDjvnAHiNtBYNViB2YFHHFdZa3TeNxJd87otft+u48w
	 +wZcQ0pVu9owQ1FtMAfIiW5reaJshSrY/7Z6t4RQI8Dc50726VgmLdLhr6ITAIIuMc
	 zX0tvYSM0rfVnglqHD6/q+EKST3Rc2gynSgGpmessJkablbUPkjGuiQTyq4v1OkPz7
	 WNQKeV1q7hkLlgCrkaDMJhDHWu77uH+z4XECkovZLyfTnpq5lAE4vMCk46hRExhx5e
	 BCDFayYzqDyjkDKzd+h3CswCdQM563VMl6WqSoTUIPv0/a9dsUn/96qQZCL/5tBqGX
	 RtHvDgVZwgFPQ==
Message-ID: <sashiko-outbox-246493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Do not override an active alternate
 mode with USB mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203-sm8750-dp-issue-v1-1-a519848958ad@oss.qualcomm.com>
References: <20261203-sm8750-dp-issue-v1-1-a519848958ad@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:51:31 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Praveen Kumar Thuppa <pthuppa@qti.qualcomm.com>
>=20
> ucsi_partner_change() switches the port to USB mode whenever the
> connector status reports a USB partner. An alternate mode can be entered
> through a path other than the UCSI alternate mode negotiation, for example
> pmic glink altmodedriver that programs muxes from firmware events. UCSI
> does not know about such an alternate mode, so a partner change handled
> after it is up takes the muxes back to USB.
>=20
> On SM8750, when the Qualcomm PMIC GLINK altmode driver enters DisplayPort,
> the USB mode update from ucsi switches the wcd939x-usbss mux, which carri=
es
> the DisplayPort AUX lines, away from DisplayPort shortly after the hotplug
> handling has read the sink capabilities and EDID successfully. The next A=
UX
> read times out with -110 and link training never runs.
>=20
> [ ... ]
> handling as before; the set() calls are now serialized per mux
> device.
>=20
> Signed-off-by: Praveen Kumar Thuppa <pthuppa@qti.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-sm8750-dp-=
issue-v1-1-a519848958ad@oss.qualcomm.com?part=3D1
