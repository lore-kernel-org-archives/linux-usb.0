Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591787;
	b=y+qGVl+fNdos/bAFNecvvVOtkFwH7s/qnYRgd+nZCiNCAefJT2tdSjEkMDdQyf9yAK1o
	 iAy4J1Tgw5nxdxQgJa+Zd4DYFdPpa07dcmTFi1fgm0y/x6o36tZqdZsvNWGvcZmmExKc4
	 P8xPPrR+L8fa6lsgjPWQaJO9dproDPBJ0eXpfJ3MtwHVznInvTizt+fLbTGCLUxlw9410
	 CrEJqV43OLUSkwDTKqpJcWxkPJjrBQ7WleLHl7QbPb4c8ni/NpOCValRzWo/DgSZAM/1n
	 FjgWQ2TgJ4tyOiifIS/d/L9IACG5VYwkXhfDHgDhyt/yw1E35VpkkBzQJhb1/6O1Ipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VCc6KyZgE01pUOU4iIY88h3TZETRoZna2edttMnJlhk=;
	b=0VmygmK5epHzbQSMYA6+N/KnahSX8qVpIRre1hNi8MYcNlBwCOC6ex/BzgEOOfJ/BaGy
	 UlTgukvuML6DlaoUrkK7C1YOUC9NUmb7YhopseLJQ8PnfFJx2m8qrUJVn0e3PxZLZdLuX
	 litgNXXYLq5UBZHbB1NCNjmPEe0dkKQXAh7doMQjAWJMn/eHEpP6Lq/pqhhRX/b/JMEa6
	 9ghPra92p5mmMBWc4IIG/fwwJ92saGfTJamGTNy2iR1gHue70KQw5GkhFsvAxHLLUHsns
	 ROWPAAiqqmt/jeIomo5Xw3PHpoJKEZ4VKMI5aQv9lzRjXgmKivavNlYL+0GGVeT/b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+Xdpw1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DAF606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+Xdpw1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559291F000D9;
	Wed, 30 Dec 2026 00:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591787;
	bh=VCc6KyZgE01pUOU4iIY88h3TZETRoZna2edttMnJlhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d+Xdpw1Rnt2p3TzrCA1bu4nEMvSM110dQRGOVR5zSAsZqrBpWTAs5eannWqedzUxr
	 E1TtWFYJRbsbzpV4ymv6jDCWLFZiMUHBhh86zrAP5PYq7LEltwFZo9RAmMlhber8M0
	 xsGitUFqAUjzAtd1/Cb0Didq3hrVjBviNt4zo6sRG07d/tzHHEkixDe5FYrLXcCWiB
	 E/ghe+lKXaQU6cNe5ao91eZLsCwhCdUuIb6x0dxNuIGF6TpvvI/q+vh667SBMIwemK
	 /bjBuL0PwD7ecSjhUGqIlm1sltvUkcvlK7KXrZopIjRuCjtJ5V8DEoYfbKAOkuFAMD
	 no43jtV/9Skrg==
Message-ID: <sashiko-outbox-292207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: typec: ucsi: Check connectors after enabling
 notifications
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jameson Thies" <jthies@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230003837.2978776-1-jthies@google.com>
References: <20261230003837.2978776-1-jthies@google.com>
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
Date: Wed, 30 Dec 2026 00:49:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: typec: ucsi: ucsi_check_connection() leaves port and mux
  state stale
- [Medium] usb: typec: ucsi: ucsi_check_connection() clobbers prev_role
  in ucsi_init()
- [Medium] usb: typec: ucsi: ucsi_check_connection() desyncs con->status
  on prev_state
- [Low] usb: typec: ucsi: ucsi_init() ignores ucsi_check_connection()
  errors
- [Low] usb: typec: ucsi: failed ucsi_check_connection() wipes cached
  CCGx CCI
--

commit 686cd26038b83a01c53b5f9c71f4d29b597a492a
Author: Jameson Thies <jthies@google.com>

usb: typec: ucsi: Check connectors after enabling notifications

This commit re-checks each connector's connection status in ucsi_init()
after enabling notifications, to catch connect or disconnect events that
happened after port registration.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index ef9b1c9ce73f1..32561ccb15aad 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2187,6 +2187,16 @@ static int ucsi_init(struct ucsi *ucsi)
> =20
>  	ucsi->ntfy =3D ntfy;
> =20
> +	/*
> +	 * A connector may have changed after it was registered but before
> +	 * notifications were enabled. Check each connector again.
> +	 */
> +	for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> +		mutex_lock(&connector[i].lock);
> +		ucsi_check_connection(&connector[i]);
> +		mutex_unlock(&connector[i].lock);
> +	}

[Severity: Medium]
Can ucsi_check_connection() leave port orientation, mux state, and power
state stale when it catches a missed connect or disconnect?

Unlike ucsi_register_port() and ucsi_handle_connector_change(),
ucsi_check_connection() does not call ucsi->ops->connector_status(),
ucsi_orientation(), or typec_set_pwr_role().  On connect it also skips
partner identity and cable checks, and on disconnect it does not call
ucsi_pwr_opmode_change() to reset con->rdo and the power opmode.

On platforms whose ops->connector_status() drives orientation or mux
routing (such as ucsi_itepd and ucsi_glink), or on UCSI v2.0+ ports,
SuperSpeed or DisplayPort routing stays broken until a later unplug and
replug.

[Severity: Medium]
Could ucsi_check_connection() desynchronize con->status from con->rdo and
con->src_pdos on an already-connected port?

ucsi_check_connection() overwrites con->status, then returns early when
prev_state and UCSI_CONSTAT(con, CONNECTED) are both set.  If a connected
charger negotiates PD in the init window without a retained CCI event,
con->status becomes UCSI_CONSTAT_PWR_OPMODE_PD while con->rdo stays 0.

ucsi_psy_get_voltage_now(), ucsi_psy_get_voltage_max(), and
ucsi_psy_get_current_max() switch on PWR_OPMODE, so they then report 0V
and 0uA instead of the Type-C values.

[Severity: Low]
Should this handle or retry errors from ucsi_check_connection()?

ucsi_get_connector_status() can transiently fail with -EBUSY or
-ETIMEDOUT, and discarding the return value leaves a missed connect or
disconnect unrecovered.  Existing callers schedule ucsi_check_connection()
via ucsi_partner_task() so ucsi_poll_worker() retries those errors.

> +
>  	mutex_lock(&ucsi->ppm_lock);
>  	ret =3D ucsi->ops->read_cci(ucsi, &cci);
>  	mutex_unlock(&ucsi->ppm_lock);

[Severity: Medium]
Does running ucsi_check_connection() before ops->read_cci() drop a pending
UCSI_CONSTAT_POWER_DIR_CHANGE event?

If a power direction change is pending in CCI after
SET_NOTIFICATION_ENABLE, ucsi_check_connection() overwrites con->status
with the new PWR_DIR without acknowledging the event or updating the port
role, then returns early when prev_state is set.

When read_cci() subsequently schedules ucsi_handle_connector_change(), it
reads the already-updated PWR_DIR into prev_role:

drivers/usb/typec/ucsi/ucsi.c:ucsi_handle_connector_change() {
	...
	prev_role =3D UCSI_CONSTAT(con, PWR_DIR);
	ret =3D ucsi_get_connector_status(con, true);
	...
	if ((change & UCSI_CONSTAT_POWER_DIR_CHANGE) && role !=3D prev_role) {

Because role =3D=3D prev_role, the handler acknowledges the event in the PPM
but skips typec_set_pwr_role(), ucsi_port_psy_changed(), and
complete(&con->complete), leaving the port power role stale and causing
any concurrent ucsi_pr_swap() to time out with -ETIMEDOUT.

[Severity: Low]
Will a failed ucsi_check_connection() wipe a pending UCSI_CCI_CONNECTOR
before ops->read_cci() on Cypress CCGx controllers?

ucsi_ccg_read_cci() returns the cached uc->op_data.cci rather than reading
hardware, and ucsi_ccg_async_control() clears uc->op_data.cci to 0 before
calling ccg_write().

If a connector change was latched during SET_NOTIFICATION_ENABLE and
ucsi_check_connection() fails or times out, ops->read_cci() then reads 0
and never schedules or acknowledges the pending connector change, which
can stall subsequent notifications.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230003837.2978=
776-1-jthies@google.com?part=3D1
