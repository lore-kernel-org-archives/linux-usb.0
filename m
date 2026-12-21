Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843444;
	b=WMtKwAN/K2xuwAmFaAU2+FjFTX4IZgwGTxX8njiv6kqV3doSEbOVOsymTXID0rgl/J0k
	 uRfTjri2ZNZxFTcE9HpslJKRvJzkDPCx8e9X+2JPR1wYX2ixvCYEX/bdlOrUGA0RRLl1l
	 wt7O/+vxsHOuq2ncOy+W5ReBEZ9g797WOnY7/4jQlW1hsztPBfH1HTF4jOzLjfdF0uhSX
	 DFjkFWPCnnp68Am0kfG1NLDecMTOAXMbVbd5Gbs+ZSrlRpJY1gXfoIOtXvguJz2Pvicoj
	 QP5hhpLiQ447a1mr9qwcYlkPQHDyi/dNQrHdFUiiVz/VDKnicaaA7A+ZOja8qmceLZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OXzd1VGFtNyvKtzhMpn0HzZEtofX+bbmZ0gXXGlZ79A=;
	b=UrPPN+fDiKpC3JvcDOJwFYwA19i4dfnxxr5jdlzNS8+iY7ki4bAUKXVm9wUXVk6obFHh
	 ytmmjpyKgqu3fnqUwcK4JF1ketIxsS1ivaJAWwXCeBKH9tR9O0+OLBbI3abzdlRUKDgKF
	 UUQ6QFSYprsmcqUoSvvGm3RdvFmEdsSbrCw/OG4piCRXHtyc5DlAzkEa7uD3bCIwAXZx3
	 DFccYiWP6CXghRUmWy50rP7ONCWecsyKFhL10/IBCD7+MEoiKIcU8WLig8FSDE1c31CAH
	 y0tZmuSlkkicwc/36iYhVe5QWkwTKb+qZ0Yj0xVumu2+poCPcyVI1ouajzr04eWzhUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWCN+Mov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA5606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWCN+Mov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842951F000D9;
	Mon, 21 Dec 2026 08:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843443;
	bh=OXzd1VGFtNyvKtzhMpn0HzZEtofX+bbmZ0gXXGlZ79A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWCN+MovcR8b7E7zuiU2NM1KEEwGoiVTRVzztSTylpVxvOICTIJsKzgsA5WXE7mxK
	 7ibsBAhEMDOB/EmNwYdWV44IzSMKi8gfAJsW9NAbLGhx+lPi26VWwL4kVT2bMkUUAP
	 RVQgB8gTGsGp38cpVwDtfFue5J5LsoxWrH7eLqZrzBJooJPn//zbb/DD9S5Vp/w1r7
	 5yX97/5wRtDAFW6Np1Bd8K85MbSAbzNASKQm8nxQaqNlhgDOI1zEFeu2QFjw40yBvN
	 DJIAVY42UJV9PZJlkZAN26XRSb0E4U+5y/7KWqy7DXZuJkTBA6+p9NNBdPwaEVq/rf
	 ON56WaWb/crQQ==
Message-ID: <sashiko-outbox-281291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] thunderbolt: Do not complete DPRX work while the
 domain is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221084645.3177287-3-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-3-Basavaraj.Natikar@amd.com>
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
Date: Mon, 21 Dec 2026 08:57:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thunderbolt: tb_dp_dprx_poll() skips TB1 freeze check and
  probes cap read
- [Medium] thunderbolt: tb_dp_dprx_poll() retries TB2/TB3 read errors
  and drops DP IN
--

commit d2620889274e24d8e246ac1fbca0051a09ce0807
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Do not complete DPRX work while the domain is frozen

This patch extends tb_dp_dprx_poll() to run for all DisplayPort tunnels
so that non-USB4/non-Titan-Ridge routers with generation >=3D 2 poll
DP_REMOTE_CAP via tb_dp_read_cap() and defer completion while the
control channel returns -ESHUTDOWN.

> diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
> index 787ff53be5f4f..b76683ff32d1e 100644
> --- a/drivers/thunderbolt/tunnel.c
> +++ b/drivers/thunderbolt/tunnel.c

[ ... ]

> @@ -1015,9 +1047,24 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunne=
l, int timeout_msec)
> =20
>  static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
>  {
> +	const struct tb_switch *sw =3D tunnel->src_port->sw;
>  	int ret;
> =20
> -	ret =3D tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	if (tb_dp_is_usb4(sw)) {
> +		ret =3D tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	} else if (sw->generation >=3D 2) {
> +		u32 rate, lanes;
> +
> +		/*
> +		 * No DPRX done to wait for but this tells us if the
> +		 * control channel is stopped.
> +		 */
> +		ret =3D tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
> +	} else {
> +		/* Thunderbolt 1, the tunnel is already established */
> +		return 0;
> +	}
> +
>  	switch (ret) {
>  	case 0:
>  		return 0;

[Severity: Medium]
Can tb_dp_dprx_poll() still complete DPRX work while frozen on
Thunderbolt 1 routers, and can the DP_REMOTE_CAP probe fail under freeze?

For sw->generation < 2 (Thunderbolt 1 and unrecognized non-USB4 routers),
tb_dp_dprx_poll() returns 0 without checking if the control channel is
stopped.  tb_dp_dprx_work() then calls tb_dp_tunnel_active(), running
control-channel helpers while frozen.

In tb_increase_switch_tmu_accuracy(), tb_switch_tmu_configure() updates
sw->tmu.mode_request to HiFi before tb_switch_tmu_enable() fails with
-ESHUTDOWN, leaving software and hardware TMU state out of sync.

For generation >=3D 2 routers that are not USB4 or Titan Ridge, probing via
tb_dp_read_cap() adds a redundant DP_REMOTE_CAP read on every unfrozen
activation and allocates a tb_cfg_request every 50 ms while frozen; an
-ENOMEM after dprx_timeout tears down the tunnel while frozen.

Checking ctl->running directly (via a helper under ctl->request_queue_lock)
would defer completion across all router generations without config-space
reads or request allocations.

> @@ -1044,16 +1091,14 @@ static void tb_dp_dprx_work(struct work_struct *w=
ork)
>  	 */
>  	mutex_lock(&tb->lock);
>  	if (!tunnel->dprx_canceled) {
> -		int ret =3D 0;
> -
> -		if (tb_dp_is_usb4(tunnel->src_port->sw)) {
> -			ret =3D tb_dp_dprx_poll(tunnel);
> -			if (ret =3D=3D -EINPROGRESS) {
> -				queue_delayed_work(tb->wq, &tunnel->dprx_work,
> -					msecs_to_jiffies(TB_DPRX_POLL_DELAY));
> -				mutex_unlock(&tb->lock);
> -				return;
> -			}
> +		int ret;
> +
> +		ret =3D tb_dp_dprx_poll(tunnel);
> +		if (ret =3D=3D -EINPROGRESS) {
> +			queue_delayed_work(tb->wq, &tunnel->dprx_work,
> +					   msecs_to_jiffies(TB_DPRX_POLL_DELAY));
> +			mutex_unlock(&tb->lock);
> +			return;
>  		}
>  		if (!ret)
>  			tb_tunnel_set_active(tunnel, true);

[Severity: Medium]
Does routing tb_dp_read_cap() errors through tb_dp_dprx_poll() introduce
a regression on Thunderbolt 2 and pre-Titan-Ridge Thunderbolt 3 routers
when DP_REMOTE_CAP reads fail?

These routers have no DPRX negotiation to wait for, yet any error other
than -ESHUTDOWN hits the default branch in tb_dp_dprx_poll() and returns
-EINPROGRESS until tunnel->dprx_timeout expires (or forever when
dprx_timeout=3D-1).

On -ETIMEDOUT, each retry in tb_cfg_read_raw() performs four 100 ms waits
while tb_dp_dprx_work() holds tb->lock on the single-threaded ordered
tb->wq, stalling other domain work for ~400 ms every 450 ms for 12 seconds
(or indefinitely with dprx_timeout=3D-1).

Once dprx_timeout expires, tb_dp_dprx_work() skips tb_tunnel_set_active(),
so tb_dp_tunnel_active() takes the inactive branch and calls
tb_dp_resource_unavailable().  This deletes the DP IN adapter from
tcm->dp_resources instead of only tearing down the tunnel as before.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-tb-dp-pcie=
-v4-0-Basavaraj.Natikar@amd.com?part=3D3
