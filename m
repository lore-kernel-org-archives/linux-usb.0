Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246274;
	b=JGZSpKI/pID3+oPZI8/AK4Z2ayF6FwqcOeqQt75IR1rWDIbq74+Jiwj2rksEootGZ46C
	 MsRlga9HB5Wz1a5UPuDBv1Z0jQLqz1uRU/GxhrtQu4hK138JczG5Iu6cltElFCAnqyOg2
	 awKJCpzzb5jrj6a2Tx0C1TPJZOAqLYoaaMeKYVdjvENXNvnSalLEo1ZF9KTg5S24yQkKa
	 u4vjDJCaJcp+5wmoDTblkxzRDcf77ZftVlCzVlwzTrCB1E1QQbzB+eC+xMxNs1oseG+Dd
	 gYllxAxSret4srv7/6n4TBewC+FqrxRfiFMyiIngY3h46QmbnJvGVjAmlBLYijo113g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EJCzVPYfx0qXDDSrWlN3c0+ViiNIHBQXS6E+4Ts6dmA=;
	b=y75BVcbsQs6l/otDHGzDqC/JpDfPkrC7Z/MFedl0YZ5M0oSpHsvcro6NtvG98xVjQFwb
	 CaHVSykX2sNgynSS3YkcdS0aUew4QMtXaWj2Gm5MiomtC6dUse43YNkRQrZw6iu6JPM50
	 GiP9Al0ca7KYBWhApJXCUUD2SdjHHAPzFIls+ymDCncrOuibZjGOZbj06PF9zSk+DUyVp
	 KFaMcpWip2JDx3anopjPWRsOvRFgRtkWbGKByg7Jgkqtg2Enysh4N9axBCNFRQV5lDOBg
	 XQemM8Qdyyi7z/B/ak6tik1TtZe1j9Fzu1q1DiyELMVZ4EjWKv7apAOarvK/nVnE6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME2MLGt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9EC606A32C
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ME2MLGt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26381F00936;
	Mon, 14 Dec 2026 11:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246274;
	bh=EJCzVPYfx0qXDDSrWlN3c0+ViiNIHBQXS6E+4Ts6dmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ME2MLGt6KHbKESub6ym98unPfnNIKIGDabdX+84B8F8JEECkGenhSp5NzNm6Hu2Rs
	 pLGGos87jJ4/Dj1dLwK3Qvw1okdiK4bY7wATtsJKXXThwVzO1YR5FajQb+sxeBlh6n
	 Da8bX9H3fOyHSXnpT3I13sdZ8lQ0ybzMtsI52OKhzRQmlIB9U26pqVYt09Eo+16ib1
	 9wVupKVZcOY0p6+BeLAhls4OqA2WmxFfiL38IJSoqy2PqgZBjhnu4+2SlhTQtPcYvT
	 0RlK67affFgKOrVjTgD8DLbq7i01XmL9SrXR2Ajra4ZPLWR6GXJljCc28r8fLlF9ht
	 XMD2G18liyQNQ==
Message-ID: <sashiko-outbox-268376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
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
Date: Mon, 14 Dec 2026 11:04:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thunderbolt: deferred DP tunnels lost or wedged across
  freeze_noirq/thaw_noirq
--

commit 108c75b1a3911a73ba3ada659d17d8d63749e763
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Defer DP tunnel creation while DPRX is pending

This patch defers creating additional DisplayPort tunnels while another
tunnel is still waiting for DPRX capabilities read to complete, and
retries pairing remaining DP IN adapters once activation finishes or
fails.

> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 4807886af36b4..e9531953fa1e5 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c

[ ... ]

> @@ -2092,6 +2103,24 @@ static void tb_tunnel_one_dp(struct tb *tb, struct=
 tb_port *in,
>  	pm_runtime_put_autosuspend(&in->sw->dev);
>  }
> =20
> +/*
> + * A DP tunnel keeps its initial bandwidth reservation until DPRX comple=
tes,
> + * so the next DP IN has to wait for it.
> + */
> +static bool tb_has_dp_reserving_tunnel(struct tb *tb)
> +{
> +	struct tb_cm *tcm =3D tb_priv(tb);
> +	struct tb_tunnel *tunnel;
> +
> +	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
> +		if (tb_tunnel_is_dp(tunnel) && tunnel->dprx_started &&
> +		    !tb_tunnel_is_active(tunnel))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static void tb_tunnel_dp(struct tb *tb)
>  {
>  	struct tb_cm *tcm =3D tb_priv(tb);
> @@ -2119,6 +2148,11 @@ static void tb_tunnel_dp(struct tb *tb)
>  			continue;
>  		}
> =20
> +		if (tb_has_dp_reserving_tunnel(tb)) {
> +			tb_port_dbg(port, "DP tunnel negotiation in progress, deferring\n");
> +			return;
> +		}
> +
>  		in =3D port;
>  		tb_port_dbg(in, "DP IN available\n");

[Severity: Medium]
Can deferred DP IN adapters be left unpaired, or all future DP tunneling
blocked, across a hibernation freeze/thaw cycle?

tb->wq is not WQ_FREEZABLE, and tb_freeze_noirq() clears
tcm->hotplug_active without canceling dprx_work or tunnel_dp_work.  If
tb_dp_dprx_work() finishes while frozen (e.g. on pre-USB4 routers where
tb_dp_dprx_poll() is skipped), tb_dp_tunnel_active() returns early:

hibernation                       kworker (tb->wq)
tb_freeze_noirq()
  tcm->hotplug_active =3D false
                                  tb_dp_dprx_work()
                                    tb_tunnel_set_active(tunnel, true)
                                    tb_dp_tunnel_active()
                                      if (!tcm->hotplug_active)
                                        return;  <-- skips tb_tunnel_dp()
tb_thaw_noirq()
  tcm->hotplug_active =3D true

Because tb_thaw_noirq() restores tcm->hotplug_active without queuing
tcm->tunnel_dp_work, deferred DP IN adapters stay unpaired after thaw.
The same drop happens if tunnel_dp_work queued by
tb_dp_resource_unavailable() runs while frozen.

If tb_dp_dprx_poll() returns a non-ESHUTDOWN error after dprx_timeout
while frozen, tb_dp_tunnel_active() also skips tearing down the tunnel.
That leaves a dprx_started inactive tunnel on tcm->tunnel_list, making
tb_has_dp_reserving_tunnel() return true and block all future DP tunnels.

Queuing tcm->tunnel_dp_work in tb_thaw_noirq() (and cleaning up or
rescheduling frozen DPRX completions) would avoid losing the retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104633.2490=
836-1-Basavaraj.Natikar@amd.com?part=3D4
