Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008264;
	b=qOhPIEYuExMDiOsXxKXnf6MAv9W1HmF+FFWrGG/tviOXRFC08ou/9rNYZelQ5ZQL21ft
	 MsMAC2zAUONrKBjlPRfio0AXYAjUSYyENS4zKbGReXX8CYH/LtZ4FJVum6DQ208PBlaux
	 5FXGPCv6X/LwxUDHHNWJ64UVQhUoI/E3UA/fsvl5jxaIvRE/yIg+FTqepc0qvtCT0shDp
	 CdefzO/LAOq+lUGXVSig9CTec5iL71kcKDhK5ZeglQvtKLjFhUdBudHleoqQK1wjaoiGJ
	 OR4LFty+xZTqwwjq98OyTzNRGAp0SWK0J4JDY7beL0ZhEsUO65YUc+XMNXMBboKVoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ETqFBCLo7U0lp+TRK9sg1ARE0k81j66R7nWagEPA4l0=;
	b=uu1Wr8kp7/08u8MW85Jg2vFGriHVTjzJwisF5qlhWwNkq/mrGaotljwnVC4ppNN0wT52
	 01wcayRm1F0mhZm/nD1KJf7Nia5yKIkIk8saOKQC7I19BgwRy513GR4oCjbDLG85P354T
	 xLDsblGgTAp+PsckBMoBK1w2TOqlKOPL7gqXUOw2LsxAw+c4q6NnuV7sXe+0AXQuPHOTh
	 eDsN5rsprJp2TiXC0316jQy/fyTdsRNf1wjl7XOSPVXnwu26KrsUFrpTzDOK+2Z0E9z6u
	 c9m/9TOAs3v6ML5WXrMZheSebSfClNzgddPQ17S2hDKKvdHDcqr/VzgOGMuoh4ngV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKwKwfWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1418606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKwKwfWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA171F01568;
	Fri, 11 Dec 2026 16:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008263;
	bh=ETqFBCLo7U0lp+TRK9sg1ARE0k81j66R7nWagEPA4l0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IKwKwfWwZzIVJDzdyZbDUhBEUtX7G1JFgREVejlRHgXoQZUmVHbX4JDHyoFSNVZG5
	 uu/1zSWUoEhIpKmXc0UL9VwwnSgK4BaKkLXUpI8TSIbwXybvx8BrLnF/kJuBILIrS6
	 YuUmQefbFABxt/uu8sjG21rYiI4Je5do7aaIHNb+MZYCxp4h0Yj860FL+HZJ0lgow3
	 T8J0yMr6lq3kSp0fJzIsWonTpsz56yyVJ48HajaHTbnnoTL8oHFHRY4VE5jRt1yZ9A
	 iuNGhSTodgAoPKfzTtFknxK0EuGA/OZJGYxVb7VzWCDGYqRf9pCFUnlU0CQ9Of1W1H
	 aWakKm49DLlvQ==
Message-ID: <sashiko-outbox-264031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-8-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-8-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:57:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: qcom_battmgr: missing wakeup teardown on
  unbind
- [Low] power: supply: qcom_battmgr: do not include linux/pm_wakeup.h
  directly
--

commit 22b07ca85ba179b3a77ab88faac5e42cfee1f6dd
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

power: supply: qcom_battmgr: Allow charger changes to wake up the system

This commit marks the qcom_battmgr auxiliary device as wakeup capable
(except on SC8280XP and X1E80100) and registers a PMIC GLINK wakeup filter
that matches USB and wireless charger property notifications.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 69473ea753f66..146cbdd88280a 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -9,6 +9,7 @@
>  #include <linux/mutex.h>
>  #include <linux/nvmem-consumer.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_wakeup.h>
>  #include <linux/power_supply.h>
>  #include <linux/property.h>
>  #include <linux/soc/qcom/pdr.h>

[Severity: Low]
Should linux/pm_wakeup.h be included directly here?  It has an #ifndef
_DEVICE_H_ #error guard forbidding direct inclusion, so this only builds
because linux/auxiliary_bus.h happens to pull in linux/device.h.  Include
linux/device.h instead, or drop this include.

[ ... ]

> @@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_dev=
ice *adev,
>  	if (ret)
>  		return ret;
> =20
> +	if (battmgr->variant !=3D QCOM_BATTMGR_SC8280XP &&
> +	    battmgr->variant !=3D QCOM_BATTMGR_X1E80100) {
> +		device_set_wakeup_capable(dev, true);
> +		pmic_glink_client_set_wakeup_filter(battmgr->client,
> +						    qcom_battmgr_is_charger_notification);
> +	}
> +
>  	pmic_glink_client_register(battmgr->client);
> =20
>  	return 0;

[Severity: Medium]
Does unbinding qcom_battmgr leave wakeup state behind on the auxiliary
device?

qcom_battmgr_driver has no remove callback and qcom_battmgr_probe()
registers no devres cleanup for wakeup.  When qcom_battmgr is unbound
while the parent pmic_glink stays bound, device_unbind_cleanup() does not
clear dev->power.can_wakeup or detach dev->power.wakeup.

This leaves the power/wakeup sysfs attributes exposed and any
userspace-enabled wakeup_source attached on a driverless device, and on
rebind device_set_wakeup_capable() returns early so wakeup stays enabled
instead of disabled by default.

Registering a devm action that calls device_init_wakeup(dev, false) on
unbind would tear down both the sysfs attributes and any attached wakeup
source (calling device_set_wakeup_capable(dev, false) alone would leave
dev->power.wakeup attached).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D7
