Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006851;
	b=1JAwRqPOgSGQ6+klXXizRdwfu8Av3l9EizQDFePldYzdQjIS0jtsEH84BSBt6W2bnysO
	 XaFdBWT7ZH3yBI2t6+a4BAwJtXWlRbUWOvlhQN2Uc/0Nu/ZJoce1szk4evNt3sVN5duQA
	 omj4o5oYglwzCfhHzb/rS4mB6LXboxZsybYQ7orW7zN5ZNgcswhMsSXrU5oy7gLIzzPnj
	 Y+cwG7PO/xlIBH+Y30P17BCptN+LrdzLUlJuE5U+s/8mfo04mIl6iMwoSwqM/tbWAtrTQ
	 aQupvkjeeVwrF6FUmdDI0z7WpZnbOQjHFTBkYqByPCe8hAvq1OJdIbuFQaOXYf5p8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1hEk3CVeT9g2oqrtm/O+71cX/mPaugaadeahSxMK0+8=;
	b=uYuGIw4uP3fMAjDXK4v/gNBj1l1ZB10yCQhMgN11cBPx1xSi+TxTOQ5Nbc5KC/IOcB5m
	 Pef1Z4i4tZjBl6h7bIH5bUC7US3YCKTdm3MsfzYE9bJX0OeYwe4JMvXYszR/HYlqoKScu
	 VGvX4ulSG50UMhyVp3j6F2eXVcDHeQFkyHuYtA8XNJMGVbH5poVUuR9LoWw/QRASKpwnX
	 v4K/JYF5iFGgZheai5aVJ4Syo6a/yBSxxhjNTqH/JjBMFKxqQAjtL1hIs8wyOQbjDP8Px
	 fdlhQ84PiCj8h+to428kMfJpcsO7xfLo/AaDcU70fQf8CqWoX1VxXjzStW/cCJgMhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV25xVeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0851606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV25xVeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AD41F01563;
	Fri, 11 Dec 2026 16:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006851;
	bh=1hEk3CVeT9g2oqrtm/O+71cX/mPaugaadeahSxMK0+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PV25xVeWvioaqMKTVbRHPbOLpo3NnirxrPjxbW2fxi1B2MHrwRzvRUOBInzmPi0jn
	 bMKhyXaHRkn8BO2D7GwUMhAcg3R9GKtLD+dtYMvbsXSzPi6TT3J7kjpKzKXIWNkTkK
	 IQvl02i0X90MwudSDqVNJMdKXY2A/PGaHW4CYe0DJkXpgk1d2HHekkoXZhZQcwcqf0
	 s6lQJZ7CgPXu6+ubW9qJn1GFb0M6RsNUYAisMlnttHFCKB6bTcLzWEZPFJtmI9TdS7
	 CgcSboMO2lQUAVH88TXeOc5ljYAJt7aAXz/UCqkUEzqqb0aJYPj8yYJvRY1ETFUcse
	 ljqLZb/IOLVSg==
Message-ID: <sashiko-outbox-263973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after
 unregistering the connectors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-3-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-3-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:34:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ucsi: unlocked ntfy read and timeout in
  ucsi_role_cmd()
- [Low] usb: typec: ucsi: missing Fixes trailer for commit 74ce3e412748
--

commit bbd8889a2a9c9e780ba48f2144824ad28921005c
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

> usb: typec: ucsi: Disable notifications after unregistering the connectors
>
> ucsi_unregister() disables notifications while connector work or a
> partner task may be waiting for its command to complete. The command then
> times out, and canceling the work or unregistering the connector waits
> for it.
>
> Connector changes are ignored once ucsi->ntfy is cleared, so disable
> notifications after tearing down the connectors.
>
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>

[Severity: Low]
This fixes a regression where ucsi_unregister() stopped keeping
UCSI_ENABLE_NTFY_CMD_COMPLETE enabled while tearing down connectors.
Should this include:

  Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index ea8a8972317dc..e1f11f7482f18 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2442,20 +2442,18 @@ void ucsi_unregister(struct ucsi *ucsi)
> =20
>  	ucsi_debugfs_unregister(ucsi);
> =20
> -	/* Disable notifications */
>  	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
>  		ucsi->ntfy =3D 0;
> -	ucsi->ops->async_control(ucsi, cmd);
> -
> -	if (!ucsi->connector)
> -		return;
> =20
> -	for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> +	for (i =3D 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
>  		cancel_work_sync(&ucsi->connector[i].work);
>  		ucsi_unregister_port(&ucsi->connector[i]);
>  		lockdep_unregister_key(&ucsi->connector[i].lock_key);
>  	}

[Severity: Medium]
Can clearing ucsi->ntfy here race with ucsi_role_cmd() and still leave
notifications disabled during teardown?

Until typec_unregister_port() finishes, a sysfs role swap via
ucsi_dr_swap() or ucsi_pr_swap() can hit -ETIMEDOUT in ucsi_role_cmd():

drivers/usb/typec/ucsi/ucsi.c:ucsi_role_cmd() {
	...
		ucsi_reset_ppm(con->ucsi);

		c =3D UCSI_SET_NOTIFICATION_ENABLE | con->ucsi->ntfy;
		ucsi_send_command(con->ucsi, c, NULL, 0);

		ucsi_reset_connector(con, true);
	...
}

CPU0                            CPU1
ucsi_unregister()               ucsi_dr_swap()
  lock(&ucsi->ntfy_lock)          mutex_lock(&con->lock)
  ucsi->ntfy =3D 0                  ucsi_role_cmd()
  unlock(&ucsi->ntfy_lock)          ucsi_send_command() -> -ETIMEDOUT
                                    ucsi_reset_ppm()
                                    read con->ucsi->ntfy  <-- unlocked, 0
                                    ucsi_send_command()   <-- 10s timeout
                                    ucsi_reset_connector() <-- 10s timeout
  ucsi_unregister_port()
    typec_unregister_port()  <-- waits for CPU1

Because ucsi_role_cmd() reads con->ucsi->ntfy without ucsi->ntfy_lock,
this is a 64-bit data race that can also tear on 32-bit architectures
since UCSI_ENABLE_NTFY_SINK_PATH_STS_CHANGE is BIT_ULL(32).

When it reads 0, ucsi_send_command() omits UCSI_ENABLE_NTFY_CMD_COMPLETE
and stalls for UCSI_TIMEOUT_MS, as does ucsi_reset_connector().  Leaving
notifications disabled mid-teardown also causes in-flight commands on
other connectors to time out.

Reading con->ucsi->ntfy under ucsi->ntfy_lock and aborting recovery when
it is 0 would avoid both the data race and the mid-teardown timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D2
