Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027125;
	b=BlZ5pzBJOtd0phGLQDXm/8m89GOQYTxdkfDF1K6sIGZbneCltDqFrAGQSC/O2hItlUTB
	 dmiFIlx8dXxJf2BEPYxReTyzpbySi4Pa8WgAdtk8f8k3T8ZhomiVVXkp2c109/Rn3pQcu
	 7UmRayERyQTKJu1NCXozuf2RETZslzjBgqH2/Hg99znkfTx+WJWlGYyfmJYtaEZZ3GZw1
	 glHCwlnYBL/B56dMB/nIy/iyFALw941XLO6yChQaKUkIQTPHS+SDfvSzgvkUGqtekEApF
	 QKEd+0zVIZjiQKkyvw1SXVmpoWAUWVebfJF+RXkTbfq4Dp38zn+auqswUY7NyAqggUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DGCS9UpRvVuJrk1ObBdW16TDPFaBEvAbsKEgJmW23qE=;
	b=EQDuX22EiqAsBZJXH7Fr6AxMOik+wUmaVCqmr9awELnvEMUQZS+wSk8bNNz7uOOu64YD
	 giw9AVECuSKEk7LIcNp4FOsFkVw2qiTyiRj2W2HqyZR3DPZsNXbgSu6eODwGjpViS+Ji5
	 +xm+iP7H+B0Q5/6Q78zF9BWf9UKC8BmIX0i+DhfVektGLWaXIugtRmioWpZn7o3z/jA2C
	 ELLS69Q/Lr9NurDjJudAtSbFWvc7aN6jwSAmT7QclQezmC11JKh0jLMFwlIPVLP+Y6dgh
	 wEndzru7iVYb/03HPi/R9lY1gf/+ux2j75H5vQDegAwxQVQrvCIM1tr/LadlEPI5iRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSkLFBIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82142606A683;
	Wed, 23 Dec 2026 11:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSkLFBIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049A91F000D9;
	Wed, 23 Dec 2026 11:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027125;
	bh=DGCS9UpRvVuJrk1ObBdW16TDPFaBEvAbsKEgJmW23qE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSkLFBIZMsuG+2EodZWMiF4OL6cczM0rMamM+wVOnuHhWLPCgN+iNDan97KwytVsm
	 okDmIlqUgL7U9vfrfJNp1ZfR51CeST06Hn9IdLK9fj+GgPHBe2u/+LI+r9OzCKiA49
	 IHsU9Og8+f3ZiG0JJv3YJw8nJabYhQHUrY1dUap+vKVhYz/El+ugHx4P0HZT7np8Is
	 4X95te8ntd2qAyQ7g2xINapEU50hG20ZUqEwEXFci3M9nTtPoW41NCjj2Ks9uLndTs
	 pQmqHqj0AozQScTPYr1RRNpkrFkkjNmiNlInd7lG8MGwqCwfFwOHW4oshEvm2hy6gj
	 xKb64AlVSssbw==
Message-ID: <sashiko-outbox-286035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] usb: typec: ucsi: Disable notifications after
 unregistering the connectors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
 <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 11:58:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ucsi: ucsi_reset_ppm() runs before ntfy check in
  ucsi_role_cmd()
--

commit 1bb75d69a3c8208bc54c56c849c09154b750ed59
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

usb: typec: ucsi: Disable notifications after unregistering the connectors

This commit moves the async UCSI_SET_NOTIFICATION_ENABLE command in
ucsi_unregister() to run after the connector teardown loop, so in-flight
connector work and partner tasks can still receive command-complete
notifications while connectors are being unregistered.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 0ef695cdeceaa..b76a528b4a45f 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2511,18 +2511,15 @@ void ucsi_unregister(struct ucsi *ucsi)
> =20
>  	ucsi_debugfs_unregister(ucsi);
> =20
> -	/* Disable notifications */
> -	ucsi->ops->async_control(ucsi, cmd);
> -
> -	if (!ucsi->connector)
> -		return;
> -
> -	for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> +	for (i =3D 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
>  		cancel_work_sync(&ucsi->connector[i].work);
>  		ucsi_unregister_port(&ucsi->connector[i]);
>  		lockdep_unregister_key(&ucsi->connector[i].lock_key);
>  	}
> =20
> +	/* Disable notifications, no command waits for one any more */
> +	ucsi->ops->async_control(ucsi, cmd);

[Severity: Medium]
Can a concurrent ucsi_role_cmd() timeout still reset the PPM and disable
notifications while this connector teardown loop is running?

ucsi_unregister() clears ucsi->ntfy to 0 before the loop, while sysfs writes
to data_role or power_role can still enter ucsi_dr_swap() or ucsi_pr_swap()
until typec_unregister_port() completes for each connector.  In
ucsi_role_cmd(), ucsi_reset_ppm() runs before checking ucsi->ntfy:

drivers/usb/typec/ucsi/ucsi.c:ucsi_role_cmd() {
    ...
	if (ret =3D=3D -ETIMEDOUT) {
		u64 c, ntfy;

		/* PPM most likely stopped responding. Resetting everything. */
		ucsi_reset_ppm(con->ucsi);

		scoped_guard(spinlock_irqsave, &con->ucsi->ntfy_lock)
			ntfy =3D con->ucsi->ntfy;
		if (!ntfy)
			return ret;
    ...
}

CPU0                              CPU1
ucsi_unregister()
  ucsi->ntfy =3D 0
  ucsi_unregister_port(&con[0])
                                  ucsi_dr_swap() -> ucsi_role_cmd()
                                    ucsi_send_command() -> -ETIMEDOUT
                                    ucsi_reset_ppm()  <-- clears ntfy bits
                                    if (!ntfy) return ret;
  ucsi_unregister_port(&con[1])
    ... pending command           <-- times out

ucsi_reset_ppm() clears all PPM notification enable bits, including
command-complete notifications, and ucsi_role_cmd() then returns without
re-enabling them because ntfy is 0.  In-flight connector work or partner
tasks on remaining connectors then time out, stalling teardown.

The same ordering affects ucsi_init(), where connectors are exposed before
ucsi->ntfy is set, wiping out the basic notifications needed by subsequent
initialization commands.

Checking con->ucsi->ntfy under ntfy_lock before calling ucsi_reset_ppm()
(while keeping the check after the reset) would avoid resetting the PPM
during teardown or initialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025833.gi=
t.tvlad744@gmail.com?part=3D2
