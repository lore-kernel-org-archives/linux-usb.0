Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923722;
	b=Aau/KmqwuUEsNrZTcMelj+aUs5C1XlUGUTTmFANiVOaiei6+JRmiJJ/NLWI6XiIP6WsY
	 rWY8jSIPJ/Fs8SylZWOVEI0+plI7vXw58Ffb0pODweulPbBtCEtTz5be3/k2DHOYf9fOx
	 KcxsB3ryliOgu0pSE7QvDOGFwUsZD51swMjobwTKxzGbYHdilQBM1saZqGWvgTecHucSl
	 suFvG3bA4c50uHHLKm/1RGaLLHa0E5IGybrcrz1wZGibJv3CW2/k7JiSlE+/C/0gCvdzg
	 6JI24oJd6JWBJFSnscaiW8Yp08jOGBr7wIxgpTAouA0z8u5tPOCz7f3zPSUihTZ+Mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dTMK5qhOq8ANAymrEZBM7/V+ii0e+vgyJczs1y/FRHI=;
	b=Du+uy7aIPmSkPb3Bc+WVfoMuzBBnzFpD9ntlkmYPpKgZdUnVw+lsWsgpWCJHyGHFhWHE
	 SHiZy+uu594DVA2eMIKg7bBp71xtBjsK6vjSLlrsYvOhZ2M/c4tb06gS8r2mgp7P2BC3P
	 DSVpsj0JPc3MBsNgIPQeOhmPyZdOp1oy0BAXS8Wg0rrkBb023JbPAq87xfySjGzhL9Bsk
	 O/k/ZrAwHgLFpz4sDw2S1I5Uupof3IL3HrKqzP1hWiJPPrXSxy4rmGIL6QXqm/bFryvFp
	 0p16PZqJPeXHslYIY4Q4k0QIJy6YuXxnHffkDj6vjCJ1NKCyjCqgWv08OhrYKj1WT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSd7T5Da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05550606A68C
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSd7T5Da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802701F000D9;
	Tue, 22 Dec 2026 07:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923721;
	bh=dTMK5qhOq8ANAymrEZBM7/V+ii0e+vgyJczs1y/FRHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jSd7T5DanUaykcoGtbKLU8h7bmq/xBDayDwN21eHCka5cpSakuzkTC9EiZtyK3AyL
	 V6FwOnnbm67c6mTXTY8SEmnlSkbW0pO+KDN/5Btnag1uMb+Uhub3hAkYDtc9nf5qqz
	 0XjCPcoN5PNVUU1RX9VyuizXl9reNc3eisrB5kZdVsZmCq9d/t6I/r/UB5ZG0+Gj5g
	 a8hY6YH1zJCMe0cxXBYME4QpxcPJ1KftRyNJK1oO8tG1AneEFs8FUqpQfepQxNCFNI
	 3YkHt69mnJxQCpFqidBqdaYJQ8ESn+IKoYULJjSxuQemNPHJ5cZYjNq1ORDBuldiq2
	 EcEBzjjRiZCZw==
Message-ID: <sashiko-outbox-283919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222065904.3533035-2-rdbabiera@google.com>
References: <20261222065904.3533035-2-rdbabiera@google.com>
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
Date: Tue, 22 Dec 2026 07:15:21 +0000

> tcpm_reset_port() does not cancel vdm_state_machine_timer, clear VDM
> state, or reset port->pwr_role. If a Source port detaches with the timer
> armed, it can fire after DRP toggling restarts and reach
> tcpm_ams_finish(). With a stale TYPEC_SOURCE role, that sets static Rp
> and disables DRP while TCPM stays in TOGGLING, blocking detection of
> source-only chargers until a sink attaches or the system reboots.
> Incoming and local Hard Resets likewise leave the VDM timer and state
> active, allowing stale VDM work to clobber port->ams or CC during
> recovery.
>=20
> Add tcpm_reset_vdm_state_machine() to cancel the timer and clear VDM
> state in tcpm_reset_port(), _tcpm_pd_hard_reset(), and HARD_RESET_START.
> Gate vdm_run_state_machine() on port->attached and
> tcpm_can_send_vdm(port->state) on entry and after tcpm_pd_transmit()
> drops and reacquires port->lock, and skip source CC updates in
> tcpm_ams_finish() when detached.
>=20
> Fixes: 0908c5aca31e ("usb: typec: tcpm: AMS and Collision Avoidance")
> Fixes: f1fbd950b59b ("usb: typec: tcpm: Fix wrong handling for Not_Suppor=
ted in VDM AMS")
> Cc: stable@vger.kernel.org
> Signed-off-by: RD Babiera <rdbabiera@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222065904.3533=
035-2-rdbabiera@google.com?part=3D1
