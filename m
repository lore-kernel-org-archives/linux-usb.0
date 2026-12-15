Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332086;
	b=pGeByu0/9d/g0nL0zZ8FRzti02ANL1SDmqj1zJH+yjZCuf5RwDvtu5mtRYf6tGoMWkMD
	 7lUk/JquVKHgI3NII/UalxIrBLDodQene2pI28xa26c60rlJ/vogGYr+v916jqOCgJJsj
	 KVaMYDhA2FbjHBqi+G4xzFeF1hAIcK6Ek4j0rbDf5N0Znr1syVlUy+WYp1R+nJ9n33+uM
	 GT2QAYoC81+ivUqvy0R2lWzZ5qCgCy+5YMIrkV0toKF1/+YzZaes9Gneg+jmOim17GJ90
	 d1yBLLgMFxRssMtO+rbCbbnr18w4Poor5pUbAJwnIUtBl+/wvP4gSIkerW14OsDWPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=agrIgqmSOmBsWqmUiyFGdORJf64xtAEtfj3n9VyIHVU=;
	b=ZPVzwojFn4R/JKWjHAsklYq+/Tl9CoKEDVbYRKNwf8a31MzT0tjKwZwEYMfNhsLpRUQB
	 BoyCmyO6gwBVCDuKhuUyEEZLY5VLm+t6d3+UJB0YZU1h9Yiw1X51ozQlgmLT5UUSiV9OK
	 Ad0sBBalgPYh/Zfo2MGxUNCJju0VqicUFRQLvnMkfq5TlCmLtVcnSV14Yr14OkO5nETVM
	 dPKvDJl+UTsMS8tptVvth6hmq1fHAOmnJxkmKLNAQce711j0tTcQPdTnaoD1ErRabPUFI
	 yMz3NiuoeFUXh6KFCahGyU/wLYaw5PNu4B3lZeHVp8OULsbxo7REp4+to1fJRB/2b9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZmkb1H4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5399E606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZmkb1H4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD931F01564;
	Tue, 15 Dec 2026 10:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332086;
	bh=agrIgqmSOmBsWqmUiyFGdORJf64xtAEtfj3n9VyIHVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZmkb1H4kxLVD08anHQ125Rl1d6TR9JjcOqBctIycT/hoyR+j8jiCyRVjuWh9Dqbf
	 JEllk/QRoYzHuRh/Yxz0zT4BIMDwiXLz2j8+15YW0vSog1akx/Wi38/9FeDDYQruxZ
	 LMhO7HDGvKVgRaQx6A96CTBMDiUWdpKQTk+IwLOE1JtDZay5FdFvVSAUP8dtML5LId
	 /1fIBXs7z4+yrQxyTbVYD38e2kEXYj1eEeFhRfZoeQFd0IcV4aa1Z/aup2AwLTAby+
	 qV2Xa6AR/LwfOSsndvkTyK9443XT77Rn/UWf/B3vmYzkC44eNXf7up6BNd+91Pt7v8
	 zAj1iL6vaHXBQ==
Message-ID: <sashiko-outbox-270432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] thunderbolt: Do not complete DPRX work while the
 domain is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>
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
Date: Tue, 15 Dec 2026 10:54:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thunderbolt: tb_dp_dprx_poll() skips TB1 freeze check and
  probes cap read
--

commit d321a7aa4068237cf92f02e981cc66a8d2577414
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Do not complete DPRX work while the domain is frozen

This commit calls tb_dp_dprx_poll() for all DisplayPort tunnels instead of
only USB4 and Titan Ridge routers, using tb_dp_read_cap() on Thunderbolt 2
and earlier Thunderbolt 3 routers to detect when the control channel is
stopped during hibernation freeze.

> diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
> index 787ff53be5f4f..8f60c349cea7a 100644
> --- a/drivers/thunderbolt/tunnel.c
> +++ b/drivers/thunderbolt/tunnel.c

[ ... ]

> @@ -1015,9 +1047,26 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunne=
l, int timeout_msec)
> =20
>  static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
>  {
> +	const struct tb_switch *sw =3D tunnel->src_port->sw;
> +	u32 rate, lanes;
>  	int ret;
> =20
> -	ret =3D tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	if (tb_dp_is_usb4(sw)) {
> +		ret =3D tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	} else if (sw->generation >=3D 2) {
> +		/*
> +		 * No DPRX done to wait for but this tells us if the
> +		 * control channel is stopped. Any other failure is left
> +		 * to tb_dp_tunnel_active() as before.
> +		 */
> +		ret =3D tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
> +		if (ret !=3D -ESHUTDOWN)
> +			return 0;
> +	} else {
> +		/* Thunderbolt 1, the tunnel is already established */
> +		return 0;
> +	}
> +

[Severity: Medium]
Can returning 0 here for Thunderbolt 1 routers still run control-channel
operations in tb_dp_tunnel_active() while the domain is frozen?

Even though tb_dp_consumed_bandwidth() skips hardware reads on generation 1,
tb_dp_tunnel_active() still calls domain-wide helpers including
tb_increase_tmu_accuracy() and tb_recalc_estimated_bandwidth().

In a mixed topology with a depth-1 router in TB_SWITCH_TMU_MODE_LOWRES,
tb_increase_switch_tmu_accuracy() updates sw->tmu.mode_request to HiFi
before tb_switch_tmu_enable() fails with -ESHUTDOWN, leaving software TMU
state out of sync with hardware.

For generation >=3D 2 routers, probing via tb_dp_read_cap() also allocates a
tb_cfg_request every 50 ms while frozen, adds a redundant DP_REMOTE_CAP read
on normal activation, and fails open if tb_cfg_request_alloc() returns
-ENOMEM (causing tb_dp_tunnel_active() to tear down the tunnel).

Checking ctl->running directly under ctl->request_queue_lock would defer
DPRX completion for all router generations without config-space reads,
periodic request allocations, or the -ENOMEM fail-open.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215103728.2585=
571-1-Basavaraj.Natikar@amd.com?part=3D3
