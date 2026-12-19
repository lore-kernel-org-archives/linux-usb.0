Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662056;
	b=rp3by1PI5Vp+QF1YBzmryiwyXh4jN2pHkDSkjMHey6b/QIKsDC1cR7mEogrSzhgyCPNb
	 kPPVec4io4fHqi1VuzKmYrSCn+wssglrp1TYesRyq9h3XZqc/W1monMB62ZUKL8l5Pbe5
	 7O2en0WKLbj1T3FlVujlDHwnFn6cOnzt1989by+2/1k0g/lYbnQG2kpNQ7xCHr8UWCtcJ
	 7AaUH3iSXr33WMl8nC4iqv6drZWj5SIn0PVEWD67Lni1KMB44njfJPBj+5vf1isODPguR
	 GA3dRytQhksCLAgRAxcuSyoqoBwP1Nw5VOUers7GzTKumk1uKxOonryV3TAaXp3eIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AICS3WxOtw3h8L89QhwWQOeOVJna1cUt5zQrLZzfo+c=;
	b=tMtmV8LvZzRmyXdMFihUuCODT5zPMz0zglOp+zH+RhFGuY4G/4jPsyHNMGlusX3f0hXs
	 ZpLzSgu871h/gfmDEEE48+YIHYNyaZmzkTbrrqqP/sVIL7/2/VSgfc7o4vhmWcpMoapS6
	 4Yf4zBV0FshBk2v4vIRM637v2O5ySU6a6I83tdNBvR6kgMRKYChiHkmFSTCTHVtaH4ew3
	 WrKm/4n2EufelaPaTyz6tRvrSZQhF6Ev8Mi5TecKwrWfEddP+sbsaaKgj1iWX8qzOSQIv
	 43muTc1N4E/oYZL4ZVKNNudQkMjfi2ekY5yWQ8XEd4Irn/frF4sbPQQRw9TbBx2206g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fauz5q23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB42606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fauz5q23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F901F000D9;
	Sat, 19 Dec 2026 06:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662056;
	bh=AICS3WxOtw3h8L89QhwWQOeOVJna1cUt5zQrLZzfo+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fauz5q23DxtDaQqAtlWuKHU4BwGhj5ayuYcrlTX1MRpXtXiThppsvKTerOymrIYnJ
	 bL7/Xqu5ZoppibBnYV94Q9YESKzWmrYZi6X9ZR+fV/KNNxSNvWKgqSYfs40ZMhamx3
	 kWCRmmpBz6cHQZ5ymuuWOIUuionlyHC0YA/xoQww1Qt2ZeDXX3y+9FXWlxTOk7hq8W
	 iX5KJT+Y8X4xyX4jzI59zeUnCVJa4KBbnA/TcIQ7WGzqmr0TQFnL0eKcWpKYYl3nb/
	 W6MdZVnsPZCy/k1v9nTRuFQzedGJaFLoEoNIjKkmArOyEPR/2rz+Z8uB9Emwvoqu6h
	 ZVpOf+c9jXM6Q==
Message-ID: <sashiko-outbox-279114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] usb: typec: ucsi: stop connector change dispatch
 before unregistering ports
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219062051.2858761-1-acelan@gmail.com>
References: <20261219062051.2858761-1-acelan@gmail.com>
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
Date: Sat, 19 Dec 2026 06:34:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ucsi: unlocked ucsi->ntfy reads race with
  ucsi_unregister()
- [Medium] usb: typec: ucsi: ucsi_role_cmd() sends sync
  SET_NOTIFICATION_ENABLE with 0
--

commit 4c0de961cb8413b39eb1e25fb15a27a89d15eba9
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: stop connector change dispatch before unregistering ports

This commit clears ucsi->ntfy under ppm_lock before disabling notifications
in ucsi_unregister(), and uses READ_ONCE/WRITE_ONCE on ucsi->ntfy in
ucsi_connector_change() and ucsi_init() so late connector change events are
ignored during teardown.

Link: https://lore.kernel.org/linux-usb/sashiko-outbox-269739@kernel.org/

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..ce9c640317a5c 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -2466,8 +2466,11 @@ void ucsi_unregister(struct ucsi *ucsi)
> =20
>  	ucsi_debugfs_unregister(ucsi);
> =20
> -	/* Disable notifications */
> +	/* Disable notifications and stop connector change dispatch */
> +	mutex_lock(&ucsi->ppm_lock);
> +	WRITE_ONCE(ucsi->ntfy, 0);
>  	ucsi->ops->async_control(ucsi, cmd);
> +	mutex_unlock(&ucsi->ppm_lock);
> =20
>  	if (!ucsi->connector)
>  		return;

[Severity: Medium]
Can clearing ucsi->ntfy here race with unlocked reads in ucsi_role_cmd() and
ucsi_resume_work(), allowing PPM notifications to be re-enabled after
ucsi_unregister() disables them?

ucsi_role_cmd() is called from the Type-C sysfs role-swap callbacks
(ucsi_dr_swap() / ucsi_pr_swap()) holding only con->lock, while con->port is
not unregistered until ucsi_unregister_port() runs later:

CPU0                              CPU1
ucsi_dr_swap()
  mutex_lock(&con->lock)
  ucsi_role_cmd()
    ucsi_reset_ppm()
    c =3D ... | con->ucsi->ntfy
                                  ucsi_unregister()
                                    mutex_lock(&ucsi->ppm_lock)
                                    WRITE_ONCE(ucsi->ntfy, 0)
                                    async_control(disable ntfy)
                                    mutex_unlock(&ucsi->ppm_lock)
                                    ucsi_unregister_port()
                                      mutex_lock(&con->lock)  [blocks]
    ucsi_send_command(..., c)  <-- re-enables PPM notifications

In addition to re-enabling hardware notifications during teardown, the plain
unlocked read of the 64-bit ucsi->ntfy in ucsi_role_cmd() is a data race wi=
th
WRITE_ONCE(ucsi->ntfy, 0) and can tear on 32-bit architectures.

ucsi_resume_work() also reads ucsi->ntfy without READ_ONCE() or ppm_lock,
racing with WRITE_ONCE() in ucsi_init() and ucsi_unregister().

[Severity: Medium]
What happens if a concurrent sysfs role swap in ucsi_role_cmd() hits the
timeout path after ucsi_unregister() clears ucsi->ntfy and disables PPM
notifications?

Because con->port is still registered until ucsi_unregister_port(), a
concurrent ucsi_dr_swap() or ucsi_pr_swap() can enter ucsi_role_cmd() while
holding con->lock.  With notifications disabled, ucsi_send_command() times
out and enters the recovery path:

drivers/usb/typec/ucsi/ucsi.c:ucsi_role_cmd() {
	...
	if (ret =3D=3D -ETIMEDOUT) {
		u64 c;

		/* PPM most likely stopped responding. Resetting everything. */
		ucsi_reset_ppm(con->ucsi);

		c =3D UCSI_SET_NOTIFICATION_ENABLE | con->ucsi->ntfy;
		ucsi_send_command(con->ucsi, c, NULL, 0);

		ucsi_reset_connector(con, true);
	}

With ucsi->ntfy now 0, ucsi_role_cmd() synchronously sends
UCSI_SET_NOTIFICATION_ENABLE with UCSI_ENABLE_NTFY_CMD_COMPLETE cleared,
followed by ucsi_reset_connector(con, true).  Neither command receives a
command-complete notification, causing two back-to-back 10-second timeouts
while holding con->lock and stalling ucsi_unregister_port() for 20 extra
seconds (along with an unnecessary hard connector reset during teardown).
Bailing out of the recovery path when ucsi->ntfy is 0 would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062051.2858=
761-1-acelan@gmail.com?part=3D1
