Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157771;
	b=ud/2PlbQN/7PlD0VQ5YfQZskwNKJVDcPD0zKDHJJvQCUKWcB8NuLOQbuMLGh5+XeMnGf
	 3c2do+xqLQcDlJeg0J/WTh4MSiPBNuPZEOBlhVg0lVYxY0V2h18i09mRg4dTkz8qbJzsM
	 8ALUByOR1exe1Czmq3Nr5cH/6KGU2gao1YoZvH6AEoSCEygGAy6VF6w4Ml3mU3xr7hkTI
	 BXRFy4AR/28gCUqYbTltwQW25n3xfTA01nSdgJY/klPcfoFJT8a5ykMTNtFgeBmPGzljh
	 SndRgv0tLP2sdPjy1l+HaKQDrCgdMEUmmLQFfTadIBgbEPDk9njnogYB8gPjonFJVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N5h2Hf7+6YXNYrsmUDz1z4VwOJjmCyjAGI+rGQB4rYM=;
	b=eNxZUP6Rk5UJq4khQAmZYZL9p3z/Hyy/+TxkS2r+oEuugzu+W5BeMrfQ5A/I5PezsyX8
	 YMj6DzXNKWb5QtbkEsw74WsEFh0vIyOzcQ7Lb0Iuj8LdGhl2miIR8K0IEvDs6M5xh66PH
	 jXOfg4Z9VZSu8fORloccT9BWnoT8Esso/l70HB0h7bTbgtHIWnE3xw9ceImFPfkT7M9ss
	 ++9Is2HCAQJh9nLZcgypowdEpf5VKNYSWlHF8PDixrGzr2/HxtpIzsgNq5gIxXPLR9jqr
	 VDEiFfYI0TbBisziQLQ/rzwZ0SjI41Zd+iQBI70BRb6VyRlU/OVTkA/KMbl1m/hLqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkGVH93f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57148606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 00:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkGVH93f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62171F000D9;
	Fri, 25 Dec 2026 00:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157770;
	bh=N5h2Hf7+6YXNYrsmUDz1z4VwOJjmCyjAGI+rGQB4rYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkGVH93f2PNxNEGUGhcdFhyGURb58+2T967JGpDomwqGo85nCq8aY8e+l2BoxHGEI
	 PgT+jExQRN3U8K+TZmCCaAuNCTmgzwWIWUVeFmB4IYJQZ7XETcjVvoZIfXGx43RSvu
	 BSh0NWI48VedVb6/jxwkz1G1cQm3bGZ99Lbaz93h3bAWkMlaNa+z0MUBDO0VXF7XZ1
	 Av/cFpVdSWlWOs50saoO8L+64qGZr1yDaNYeu4PIgOoPoXgw6IhkWwMaLj/Y5U/RJR
	 8v1umnV31FHK1NAmYsRT/Y0Kjx86qPhaJEt499cVAH+5sSRZcPcWa7P67HG/IOPl33
	 2gARH2H+T+fRA==
Message-ID: <sashiko-outbox-287774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb: typec: mux: ps883x: omit
 CONN_STATUS_1_DP_SINK_REQUESTED on DP Pin C/D/F
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224235210.29073-1-lnicoara@thinkoid.org>
References: <20261224235210.29073-1-lnicoara@thinkoid.org>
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
Date: Fri, 25 Dec 2026 00:16:10 +0000

> ps883x_set() currently sets CONN_STATUS_1_DP_SINK_REQUESTED (BIT(1)) in
> REG_USB_PORT_CONN_STATUS_1 (writing 0x87 instead of 0x85) for DisplayPort
> Pin Assignments C, D, and F.
>=20
> On a Dell XPS 13 9345 (Snapdragon X1E80100) connected over Type-C to a
> Dell U2720QM 4K60 monitor in 4-lane DisplayPort Alt Mode, live hot-replug
> consistently fails when 0x87 is written: DP AUX EDID reads fail, LTTPR
> link training fails (-6/-104), disp_cc_mdss_dptx1_link_clk gets stuck
> off (-16), and the monitor's internal USB hub disconnects in a loop
> until the monitor is power-cycled.
>=20
> Omitting CONN_STATUS_1_DP_SINK_REQUESTED (writing 0x85) resolves the
> failure completely: cold boot and repeated live hot-replugs across both
> cable orientations attach cleanly at 3840x2160 with zero DP AUX, LTTPR,
> clock, or vblank errors.
>=20
> Sending as an RFC because I do not have access to the Parade PS8830
> datasheet to verify whether BIT(1) is a UFP_D/sink-direction flag that
> should never be set for DFP_D hosts, or whether other PS8830 boards or
> docks depend on it.
>=20
> Fixes: 257a087c8b52 ("usb: typec: Add support for Parade PS8830 Type-C Re=
timer")
> Assisted-by: LLM
> Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224235210.2907=
3-1-lnicoara@thinkoid.org?part=3D1
