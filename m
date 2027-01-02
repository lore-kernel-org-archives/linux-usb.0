Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899208;
	b=2nAaM8LlT0Be/WTqRlYOpapwzFcg5XNh/HyzA0FsKGqJJjZ56/+qC/Q4VuhZIZ074bnj
	 Nw6OVyQKjMu4CtE7r2YJOmSc/+ghvUL4gaMC3pI3OJctD2rHchHomzcojQDonia02VQ5+
	 /miPr/enoImFm3lQZv3HH+xZQyo1UZC5qwkUr8mAJKo/jgjNDilFDSjn3wlX5daXkQG11
	 1QLIB+KC9tlsGlt+XHfsxfav4Ln4hmys/WFaPJvFwLXr6Hthy6Nlzqa9E3T83AjvOdnfk
	 9cGlFDRyUz8xsoXJ5fNsXP6Q83s6izIb+kw4uIY3XgUq77S3vGqq082FB+ffKkSTOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zt+QG7dbKgLTJkd0qK68mWEgjIwnNX8sisEDGVd3Sg=;
	b=zhnlO6qtaiTZ/izdgAOMbtnw/Gtbh/8nOcmylQEOuxh70FDcBt9WtULH85e3edfGK0P+
	 eqrPQyCqXDq5AV7D99EFs8bFhGg08VUvIVq7XuSpJUVtoKLQFpoFecuJEWvyEC0CCMtqF
	 9L8BivGDB5CjkCLQFn9Y33WRNANIe2u+12MD2W6QT7HLudc3ZHC6VCMUVpiA7IvS4avPu
	 lwZXpFzWEffsVXbWv/ewA8oXsdQPlIZVHMXl5y1JwnMoul4gMfqq0aI8Xzg5LCVYC6lxp
	 KUlXiscKiJYOQhqujGd5A58uvqz1Dbc8BanL99hjMM4qJ5Q037mSDrB4uEpNANYr01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozdy9P3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B37606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 14:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozdy9P3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177C51F000CA;
	Sat,  2 Jan 2027 14:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899208;
	bh=8zt+QG7dbKgLTJkd0qK68mWEgjIwnNX8sisEDGVd3Sg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ozdy9P3aaKuiuHH9/TEdCqyNPQyhRY7me9eZjzNesx0ZKf8CvxJvEmjTXzp4idRpX
	 hBMJiM9bO5KD8OfTrPO5XBCLl0wWfmUI+OEHD8oiduDBiXcuLTChJ7JgHQROipXrKF
	 OA8opWNIrKnkqdS4aEN+AEqgqUNwWvUObUAFMEUAkji8gICYGoalzmOiefqe0Q5Hin
	 ZPUPAMPfe7faIsoQ6nn5SFS7UwkGGkb5ZoCJAPreNS1rSwFeBClvE45m7wmt8vdDHs
	 qkmOkNNx+xYR9qsWGzeBHE6+0JMj1/TlTJUmBBjV2OoXmsnIjVDzXC1FQWNPoRuMcJ
	 3csU9g7w/cXsQ==
Message-ID: <sashiko-outbox-295511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: Don't hard reset the only source of
 power
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mark Brown" <broonie@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270102-usb-typec-no-reset-v1-1-444c59876c35@kernel.org>
References: <20270102-usb-typec-no-reset-v1-1-444c59876c35@kernel.org>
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
Date: Sat, 02 Jan 2027 14:13:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: tcpm: hard_reset_state() skips state check before
  SNK_READY
--

commit afd7ac3f2b7384510a4ff2489fd2f29ee4ca7453
Author: Mark Brown <broonie@kernel.org>

usb: typec: tcpm: Don't hard reset the only source of power

This commit makes hard_reset_state() return SNK_READY instead of
triggering a hard reset when a non-self-powered sink port has VBUS
present and is not PD-capable.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f349..874be441662fa 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -5326,6 +5326,10 @@ static void tcpm_acc_detach(struct tcpm_port *port)
> =20
>  static inline enum tcpm_state hard_reset_state(struct tcpm_port *port)
>  {
> +	if (port->port_type =3D=3D TYPEC_PORT_SNK && !port->self_powered &&
> +	    !port->pd_capable && port->vbus_present)
> +		return SNK_READY;
> +
>  	if (port->hard_reset_count < PD_N_HARD_RESET_COUNT)
>  		return HARD_RESET_SEND;
>  	if (port->pd_capable)

[Severity: Medium]
Should this check restrict port->state before returning SNK_READY?

Unlike the check later in hard_reset_state(), this does not limit
SNK_READY to SNK_WAIT_CAPABILITIES and SNK_WAIT_CAPABILITIES_TIMEOUT.
Because tcpm_vconn_set() does not require port->pd_capable, a VCONN swap
can still be pending while !port->pd_capable.

If VCONN_SWAP_WAIT_FOR_VCONN times out waiting for PS_RDY,
hard_reset_state() now transitions straight to SNK_READY, where
tcpm_swap_complete(port, 0) falsely reports success without disabling
VCONN or updating port->vconn_role.

A failed or timed-out SOFT_RESET_SEND during a pending VCONN swap hits
the same false success path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-usb-typec-=
no-reset-v1-1-444c59876c35@kernel.org?part=3D1
