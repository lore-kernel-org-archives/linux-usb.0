Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007273;
	b=5qgGRYhnDuydv5/5OPIzpAZZ7G+43OGehbuT/6CNV8TuMX2UGycZX558lYhqqBCg2rbk
	 cY3bhrPm4cpQATz/DoJbWEROAoake2P5yhv1K7Soc5qPU59TYyolFMPB61z9WYDQaGPuy
	 vNN3g3ce9zDkv6pQ2XNVK52xqT/MASXkZXlBCQ9HErEJSIkcMzKcmyZXglXk6SaKd8zpb
	 jLkouLc3lULCEOC4PrbYlwvIFaKZZ1GjB6LhF9OLDWH2h9VbGFpjHMRSeQqBav8F7jVf5
	 TzFoJstcRlaBfs/jZKyhzDs2li+He7Q4Om4SsTiokUFi5g0O1IoFt2btn/a33oM5WeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007273;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dzF2QKBX1cCwVY23p9SAZJS8pekAJmPC2+LxMLwgaiw=;
	b=2T6SsoHH9v837HQjZ3tApYDqk81mDsoRbvLjJ6VJg4kHZhZbRGCMDHbBE66OgzG1xIYp
	 EanK8ltji7Ik5i1EQnekB5et4Qp3WIRg0vBv7TAEOLiFYbLKjvuOvOYnlSb6QiJzbdC3O
	 8OyC29eXgKlGq+HQkbudZxJ9U+ouYIGVzaP5d3fUh1086L+wnpd87up381jYrIVUI6LB/
	 cPzNXxI4jHFS37U3hCSL5wYHwfqm6v1sdcWCj+wmR7JdCdJzXMWyA33Zbu6eYAysNV74Z
	 V3uW3uRK/7PpLFGJ/LonibkJBuPIOJwJDMSmKmSpq1erelLHPhaGpJiISFRE07WUvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6B9BnEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FD9606A335
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6B9BnEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795EF1F01563;
	Fri, 11 Dec 2026 16:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007272;
	bh=dzF2QKBX1cCwVY23p9SAZJS8pekAJmPC2+LxMLwgaiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6B9BnEtf+Xc9tlpcLhi2Zp181rIQHTjgkvEWVoEHxOiqASVfJxwZCK7MBQmrW2pz
	 wyiYyiJEaMFZFHdRNtTXEz7nc0RcnRGulyFVl4NxcWJp8roH+V9SE3A19+O6BW2OB8
	 H2y2Z9i669EhidYvdRmh1y6YpLERdlC0L1LT2JC7i+jHYkvrYwF5JeqTk8OKzndhIj
	 LbOif3q0UnRbJ8glTRI7dTitxhVJibnFzFRdXpLHTrHrj4O6XtTwpKW46jwlMhcS2d
	 A38+2DK71Hx9lkIgpkGcvdQyWH9/cJ8ixhFcmV/uqCvYVijZcKaoVnY5GV38uocaK3
	 H1YPH9jIQqf8w==
Message-ID: <sashiko-outbox-263988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on
 unregister
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-2-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:41:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ucsi: unlocked read of ucsi->ntfy in
  ucsi_role_cmd()
--

commit 0c66399c2d5a071731116846f3d3810a53821f06
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

usb: typec: ucsi: Clear the connector state on unregister

This commit clears ucsi->connector, ucsi->ntfy, and EVENT_PENDING in
ucsi_unregister(), and adds ucsi->ntfy_lock to serialize
ucsi_connector_change() with updates to ucsi->ntfy and ucsi->connector.

Link: https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.c=
om/

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9e453d216c169..ea8a8972317dc 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -2433,6 +2443,8 @@ void ucsi_unregister(struct ucsi *ucsi)
>  	ucsi_debugfs_unregister(ucsi);
> =20
>  	/* Disable notifications */
> +	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
> +		ucsi->ntfy =3D 0;
>  	ucsi->ops->async_control(ucsi, cmd);
> =20
>  	if (!ucsi->connector)

[Severity: Medium]
Can clearing ucsi->ntfy here race with the unlocked read of con->ucsi->ntfy
in ucsi_role_cmd()?

While ucsi_unregister() has cleared ucsi->ntfy but not yet unregistered the
Type-C ports, a concurrent sysfs role swap whose command times out enters
the recovery path in ucsi_role_cmd():

CPU0                              CPU1
ucsi_unregister()                 ucsi_dr_swap()
                                    mutex_lock(&con->lock)
                                    ucsi_role_cmd()
                                      ucsi_send_command() -> -ETIMEDOUT
  scoped_guard(&ucsi->ntfy_lock)
    ucsi->ntfy =3D 0
                                      c =3D UCSI_SET_NOTIFICATION_ENABLE |
                                          con->ucsi->ntfy  <-- data race
  ucsi_unregister_port()
    mutex_lock(&con->lock)

Because ucsi->ntfy is a 64-bit value with bits above 31 (such as
UCSI_ENABLE_NTFY_SINK_PATH_STS_CHANGE at bit 32), this unsynchronized read
can tear on 32-bit platforms.

In addition, if ucsi_role_cmd() reads 0, it sends
UCSI_SET_NOTIFICATION_ENABLE with UCSI_ENABLE_NTFY_CMD_COMPLETE cleared,
which can stall teardown for up to two UCSI_TIMEOUT_MS timeouts while
ucsi_unregister_port() waits on con->lock.

Reading con->ucsi->ntfy under ucsi->ntfy_lock and skipping
UCSI_SET_NOTIFICATION_ENABLE when it is 0 would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D1
