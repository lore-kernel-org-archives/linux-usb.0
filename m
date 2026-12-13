Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181558;
	b=r/pQf7WUsl2wHimk5oMIwL5p8sW7jaEvMggJ2MTIbOob7IGMrneQh+wSBIBif2r+nOUu
	 qX//8f88gGNNO5QzMOkgm0qbQQxS3lnhhTMI6zheSNdnl9XNdD79a+CA5sA2d+Y09HfHv
	 myVnTYBUmpyCRmzvpyzTGxBs+U4dLRO7aippsMOTV0eBNRh4f+VpWlX7V7t01QC6uqza3
	 zCm9pX18SeiFMDetv9WJhBp3WoQ9bmuZ2EaB80OOrxBWQrRvcJ0mGFcpxFJzvIBmzhm9m
	 qlrR9cNevEisLbm+Gbd8meRYmoS+O/fA4fm26BVKBYthl8Dac+YTjncnWUKXLKjCfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181558;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UFLwdfigYNUq7T1rV3CuV92tFvlU9vHv1zkkazXqiD0=;
	b=rQ3gLX7KPvhSOLc8EuuvjgvZrX/OJjw/dKeQYgLajahe3VJz9cp/gRepue1ka7Gmg7u6
	 fBM4vcVV70jDusPE2injktX34Xd+BV734yOUvvqovfEgL7dL4f9MP+zyaQFHgPQD3cZ73
	 JMpBzZ4J8jQx6YzmCERwptdkPHNsvNlLMyGl8WaoV50UEz6R3tD5p5uo9/C/f0QaM4Y1c
	 dZxVcuSuQtsnmjIvK6egWshenN+TLVJyFU3in6Wull/KEWXTyqpnmI4hlZkldWCo83SXf
	 s8WgAv7YD010ForTGxZx/pPvtDFusxW/75i4MGPaFpgMvkhOOIrTCVTa3n82340SL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0Hp8YWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F54C606A31D;
	Sun, 13 Dec 2026 17:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0Hp8YWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF411F00936;
	Sun, 13 Dec 2026 17:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181558;
	bh=UFLwdfigYNUq7T1rV3CuV92tFvlU9vHv1zkkazXqiD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k0Hp8YWppI/T43IDIEwVwEUHpjrNwBUAa/5Vzn7ERODlVqP+uexXfrremDzGya6Lr
	 tBGvr3IojbDOq3OupY+NK/oWTq1hfJRzQuYDCInqXCWILxi09YVk0m3TA4dUgntKrw
	 xFvuRRP+6scxiTPISeapbKhansoB/68J28ypB/5pj8BSqSjbzHg9vez305ij/imSoY
	 e/F8Q0hKoLozGC3RJ2uWL56KCph+KcTA3PVMzAt6KYCYCUBwaUnaOGY1yCva9uqblR
	 3n1KKnawFSUbJ1wqHks6A9LkPOhWgFOsWnIdBlVFLC61iRkcnYHRA+3DjkpWWOEH3U
	 ZgOizHqB5XIQg==
Message-ID: <sashiko-outbox-267032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/12] power: supply: Add MediaTek MT6375 charger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-7-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-7-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:05:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] power: supply: mt6375: stale AICR race in
  mt6375_chg_update_aicr()
- [Medium] power: supply: UAF of parent and desc in
  mt6375_chg_update_aicr()
--

commit 943c9af017e6613405ac35f43fbd947a03bb8fd5
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

power: supply: Add MediaTek MT6375 charger

This commit adds a battery charger driver for the MediaTek MT6375 SubPMIC
that sets charge limits from the monitored battery, tracks input current
limits from the sibling TCPM power supply, and provides the USB OTG VBUS
boost regulator.

> diff --git a/drivers/power/supply/mt6375-charger.c b/drivers/power/supply=
/mt6375-charger.c
> new file mode 100644
> index 0000000000000..f2ffae421753d
> --- /dev/null
> +++ b/drivers/power/supply/mt6375-charger.c

[ ... ]

> +static int mt6375_chg_update_aicr(struct power_supply *psy, void *data)
> +{
> +	struct mt6375_chg *chg =3D data;
> +	struct device *tcpc =3D psy->dev.parent;
> +	union power_supply_propval val;
> +	int ua =3D MT6375_AICR_DEFAULT_UA;
> +	int ret;
> +
> +	if (!tcpc || tcpc->parent !=3D chg->dev->parent ||
> +	    !strstarts(psy->desc->name, "tcpm-source-psy-"))
> +		return 0;

[Severity: Medium]
Can this dereference a freed tcpc or psy->desc when mt6375_chg_probe()
scans existing supplies with power_supply_for_each_psy()?

power_supply_for_each_psy() iterates via class_for_each_device(), which
holds a reference only on &psy->dev and does not synchronize with
power_supply_unregister().  In device_del(), klist_del() returns without
waiting for active iterators and put_device(parent) drops the parent
reference without clearing dev->parent:

CPU0                                  CPU1
mt6375_chg_probe()
  power_supply_for_each_psy()
    ... (holds &psy->dev ref)
                                      hid_destroy_device()
                                        power_supply_unregister()
                                          device_del(&psy->dev)
                                            klist_del(...)
                                            put_device(parent)
                                        put_device(&hdev->dev)
                                          kfree(hdev)
    mt6375_chg_update_aicr()
      tcpc->parent                    <-- use-after-free

Any concurrently unregistered hot-pluggable supply (such as a USB or
Bluetooth HID battery) can trigger a slab use-after-free on tcpc->parent.
Similarly, if the sibling mt6375-tcpc device unbinds concurrently, its
devres teardown frees port (embedding psy_desc) and psy_name right after
power_supply_unregister() returns, causing a use-after-free on
psy->desc->name.

> +
> +	if (!power_supply_get_property(psy, POWER_SUPPLY_PROP_ONLINE, &val) &&
> +	    val.intval &&
> +	    !power_supply_get_property(psy, POWER_SUPPLY_PROP_CURRENT_NOW, &val=
) &&
> +	    val.intval > 0)
> +		ua =3D val.intval;
> +
> +	scoped_guard(mutex, &chg->lock) {
> +		chg->aicr_max_ua =3D ua;
> +		ret =3D mt6375_chg_set_aicr(chg, ua);
> +	}

[Severity: Medium]
Could a stale input current limit overwrite chg->aicr_max_ua and
MT6375_REG_CHG_AICR here?

mt6375_chg_probe() registers chg->psy_nb with power_supply_reg_notifier()
before calling power_supply_for_each_psy(), so the initial scan and an
asynchronous mt6375_chg_psy_notifier() callback from
power_supply_changed_work() can run mt6375_chg_update_aicr() concurrently.
Because ua is read before taking chg->lock, an older read can win the lock
after a newer update:

CPU0 (probe)                          CPU1 (notifier)
power_supply_for_each_psy()
  mt6375_chg_update_aicr()
    read ONLINE=3D1, CURRENT_NOW=3D3A
                                      mt6375_chg_psy_notifier()
                                        mt6375_chg_update_aicr()
                                          read ONLINE=3D0 (ua=3D500mA)
                                          lock(&chg->lock)
                                          aicr_max_ua =3D 500mA
                                          mt6375_chg_set_aicr(500mA)
                                          unlock(&chg->lock)
    lock(&chg->lock)
    aicr_max_ua =3D 3A                  <-- stale overwrite
    mt6375_chg_set_aicr(3A)
    unlock(&chg->lock)

Both chg->aicr_max_ua and the hardware AICR register then remain at the
stale limit until another Type-C power-supply event occurs.  Extending
chg->lock around power_supply_get_property() would risk an ABBA deadlock
with the TCPM supply lock via the OTG regulator callbacks, so serializing
AICR updates through a dedicated mutex or a single work_struct avoids both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D7
