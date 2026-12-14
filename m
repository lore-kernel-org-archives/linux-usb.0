Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246284;
	b=fDaPW4cdtSupd923I6X6MEp1VDUoUH0tWlWmXyRSkceeZA0xR8tRxWdxVNzfiDAeMMBf
	 NYybsvNPjods+9bL5if/Uf47a1CzU67MGlmqdu7wJhQvC7SbnNSGUGark4xQeG+CcPlSI
	 /fugPCWg/xSmAgmzbXQqh34IvCYOClMVTThFRCfWZ0fFcxuY5TWXP+1eKbVMvCWvRb47o
	 Xa3Gc3MA3Y2wcCJNkBbPi2NNhG3qhYPqdPd1re6wiwWqWT99c6H44vdseE//hX25zwId0
	 6n8GQLJqe7jfZml+KBYUqd84VmyyoOry4z/q0/U4XjpeTaqBSDuv49c1G1ZXOpoVSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CJHwV77frSKGK6YuuSmW6aNLG3hJ9/xhMOsJn1eWX/k=;
	b=giXYlGiYRjcoo6zPGmfzygOrnkLQrSpOaOlxvX1gJQt+2O5KQur1jpKMo7jG3L8LDzjJ
	 eNjK9w2lFnmOdNSgrAe/JTryOqlvAt+HNhgDrxc7+XvduU/iHbg58RE2pfnOsseL1Mbmk
	 QfGsgmpAcACcdIlb6Mue83VaSCMF8Labe3OpnaMfPZQpDJxWsQcoJhRHui0AdDJNOGxug
	 ZSP4T6jhKwc1Tt4jBfKKBa4NVzdo4s0ipVGLi7GB9SLqWyea7TaSztOn+SUx5Vx68VcIt
	 Fodb5UNRI991uAcw8CiD6bDRbAKaVU75e0SAfGr5pH2qzRiqYGUsWEw/On1EvHa2m4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ+oZrw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8C7606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ+oZrw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8706A1F01565;
	Mon, 14 Dec 2026 11:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246284;
	bh=CJHwV77frSKGK6YuuSmW6aNLG3hJ9/xhMOsJn1eWX/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQ+oZrw5ZZOuN1i3Qkyv2Yua5O/223ncuLHfUGvj6eURvOsb5Vlcbwrw8s8Kcq8y8
	 Cd8LZ6wOLC4bpTwZBUtOOMjrezxc/ry2ldYOR1pYzZ1yKGPASKrnJz5EE/Hd8r5xqw
	 TOofpsSyEqEicv2bg/URehx3Bjv+XB056jQpB2OXkShSvC8n3sbXhR/z2MYdAkkdgt
	 ECloBdNG9lRvb+g41KjBt5klBFCCS9Bpvz59jzsB1EESp2ic3yIfXePGH6Ol7La/8x
	 XhJ5WmRTebRIprCoRbIG41dcmrcv/81SIMb8ZlayW/p9rmSNoryR8Xs4mejYAa9sbB
	 mvWQMm8c3D7+A==
Message-ID: <sashiko-outbox-268378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while
 the domain is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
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
Date: Mon, 14 Dec 2026 11:04:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thunderbolt: early return in tb_dp_tunnel_active() drops
  post-thaw DP setup
- [Medium] thunderbolt: tb_dp_tunnel_active() strands inactive DP tunnel
  on frozen OOM
--

commit f6646aa88ba1b6f326905c9a2535d0a1ef976e43
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Do not handle DPRX completion while the domain is frozen

This commit returns early from tb_dp_tunnel_active() when
tcm->hotplug_active is false so that DisplayPort tunnels are not torn down
when the DPRX activation callback runs while the domain is frozen.

> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 9377f04e6efa9..4807886af36b4 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -1929,6 +1929,7 @@ static void tb_dp_tunnel_active(struct tb_tunnel *t=
unnel)
>  	struct tb_port *in =3D tunnel->src_port;
>  	struct tb_port *out =3D tunnel->dst_port;
>  	struct tb *tb =3D tunnel->tb;
> +	struct tb_cm *tcm =3D tb_priv(tb);
> =20
>  	/*
>  	 * If the DPRX read was canceled the tunnel is already being torn
> @@ -1940,6 +1941,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *=
tunnel)
>  		return;
>  	}
> =20
> +	/* tb_freeze_noirq() does not cancel the DPRX work */
> +	if (!tcm->hotplug_active) {
> +		tb_tunnel_dbg(tunnel, "domain is frozen, leaving as is\n");
> +		return;
> +	}

[Severity: Medium]
Does returning early here permanently drop post-activation setup after
tb_thaw_noirq()?

For a DP IN adapter on a non-USB4, pre-Titan Ridge router, tb_dp_dprx_work()
skips polling, marks the tunnel active, calls tb_dp_tunnel_active() once,
and exits without requeuing.  Hibernation then transitions through
tb_thaw_noirq() to write the image (or continues running if aborted), which
only restores tcm->hotplug_active without recreating DP tunnels or
re-running the callback.

As a result, tb_reclaim_usb3_bandwidth(), tb_configure_asym(),
tb_recalc_estimated_bandwidth(), and tb_increase_tmu_accuracy() never run.
USB3 tunnels remain starved of the bandwidth released in tb_tunnel_one_dp()
and TMU accuracy stays unconfigured.

Deferring and requeuing inside tb_dp_dprx_work() when the control channel
is stopped would avoid losing this setup across thaw.

> =20
>  	if (tb_tunnel_is_active(tunnel)) {

[Severity: Medium]
Can this early return strand an inactive USB4 or Titan Ridge DP tunnel in
TB_TUNNEL_ACTIVATING?

While frozen, tb_dp_dprx_work() keeps polling every 50 ms through
tb_cfg_read_raw(), which calls tb_cfg_request_alloc() before checking
!ctl->running.  Under hibernation memory pressure, an allocation failure
returns -ENOMEM, and unlike -ESHUTDOWN, tb_dp_dprx_poll() does not ignore
tunnel->dprx_timeout for -ENOMEM.

Once the timeout elapses, tb_dp_dprx_work() invokes tb_dp_tunnel_active()
with the tunnel still in TB_TUNNEL_ACTIVATING and exits.  Returning before
tb_tunnel_is_active() skips teardown, leaving the DP IN and DP OUT adapters
occupied and bandwidth requests failing with -ENOTCONN after thaw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104633.2490=
836-1-Basavaraj.Natikar@amd.com?part=3D3
