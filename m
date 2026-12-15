Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348276;
	b=fkvwDoRkIgZHWz8xFRTY4HCZbahnRzGZWJgdOG4Vkbhwicne9zYScf4Eokb6FM4JVdOM
	 oW7rvmsNuNiJLCWnAwvTqzZMpWefWBGa82vJbRHVP3FKVprQabGPzYGuePv5/9iYaLN9Y
	 1M02yoc9FLl8cnRf0jrwyIpkSIsatRwUce4WZOeIn/Idq05C226yNTqWVuRhaf62+DcWF
	 smYAHifG7SE92MS/0ctkn8sMxMwguwqmkw2aojuYHA3zPyxr7Kkde5Dc/FuxkDTcsXLvi
	 gq9G1kLwx4HD487Z3qKEEylLS8nkIjLZNHOnM96SesvLSW4Zshu+Xd+vdzOZYMwjZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HTTW4EnzemF4MLizzKt0uthwxGjVCnqhsJ2CJO1udgU=;
	b=sMS8Gzt97hGBVBYvJGs8eY6pOx53h+a1N0p/JQKi2LfuGJpWTfuBtoVwTQh+xRHh9ziK
	 e+YbdMqq1YC8Sm6bmDojbgvzU7XSLirsWEzQtvPtLPAjae8bqtpRTAtEzVZquDvfx8w3d
	 xqwAHi3atR9AjMlfakAHzfGj4XKva3qmzdl/kEcTkMAMO08HPH+7DqLPbR3uDGsWGQE+P
	 CzlNG5X7ZSqows2kdhQ7fjLroLgSRcOoETYjs8/gv1pq3lveSZUxMKECal65fsifVRDRV
	 UmRv93eK1ApfEMTE76TWU2UCm1TdF9kbECTMwfkS1Sxahk0B2ZHP4DXc8/GuXa3GLhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b14No8+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E1B606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b14No8+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607E21F01564;
	Tue, 15 Dec 2026 15:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348276;
	bh=HTTW4EnzemF4MLizzKt0uthwxGjVCnqhsJ2CJO1udgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b14No8+ZpKyWZYVJdqc9o2Qe6PMarUR2V/z/aZnx6OcmulfuIA6mkehzbaRrQHPuD
	 TEWwdWIDUD4frg6wSv136v7h1w47mZIIJtApKD2HnX3HrGzUxpssBAOBwXEHkvAipC
	 7KbbwYau5j/QA3ENYG5wvGv0NQ3wwZbFCS9mLqtgPlnnLK0/Io6lIqd7srDwZZRwe9
	 1GMJZgolq+QTkbc4WPW9zfrT4Kqcy4R1srKp/5m3Yap2VvRFFIOWLHxM+I6Fo5lMIG
	 p+8fe51SWeySiJkmYQhDI9gSnJjNEtJv/VpgKS2oJr4bltYuN3swf3vY4EAlXzQTuG
	 T6su4NT/TPWaw==
Message-ID: <sashiko-outbox-270944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <be966525cae3496380cd0f9e2fad6a7c0799d470.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
 <be966525cae3496380cd0f9e2fad6a7c0799d470.1797346316.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Tue, 15 Dec 2026 15:24:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: qcom-pmic-typec: stale cc_pending left set on
  resume
- [Low] usb: typec: qcom-pmic-typec: missing wakeup cleanup in remove()
- [Low] usb: typec: qcom-pmic-typec: mix scoped_guard() with goto error
  handling
--

commit b7b5ec5041fc75b1e869041bad148e04a1bfe15d
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

usb: typec: qcom-pmic-typec: support wakeup on attach and detach

This commit adds suspend/resume support and optional wakeup on attach/detach
and CC state interrupts to the Qualcomm PMIC Type-C port driver, deferring
port IRQ notifications until resume and retaining pending CC notifications
across debounce windows.

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/=
typec/tcpm/qcom/qcom_pmic_typec.c
> index 58d1e6aae637d..aae8430d6ae71 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
> @@ -110,6 +110,9 @@ static int qcom_pmic_typec_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		goto pdphy_stop;
> =20
> +	/* Off by default, userspace enables it through power/wakeup */
> +	device_set_wakeup_capable(dev, true);
> +
>  	return 0;

[Severity: Low]
Should qcom_pmic_typec_remove() tear down this wakeup capability with
device_init_wakeup(&pdev->dev, false)?

Driver core unbind in device_unbind_cleanup() does not disable wakeup or
clear can_wakeup, so unbinding leaves power/wakeup sysfs attributes and any
enabled wakeup_source attached, and a later rebind inherits the enabled
state instead of starting disabled.

[ ... ]

> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers=
/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index 97eb45259f7ae..28b5fe16ffc5f 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c

[ ... ]

> @@ -370,6 +386,14 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_d=
ev *tcpc,
>  	bool attached;
>  	int ret =3D 0;
> =20
> +	/* A CC change can race with a new debounce after notification. */
> +	scoped_guard(spinlock_irqsave, &pmic_typec_port->lock) {
> +		if (pmic_typec_port->debouncing_cc) {
> +			pmic_typec_port->cc_pending =3D true;
> +			return -EBUSY;
> +		}
> +	}
> +
>  	ret =3D regmap_read(pmic_typec_port->regmap,
>  			  pmic_typec_port->base + TYPEC_MISC_STATUS_REG, &misc);
>  	if (ret)

[Severity: Low]
This isn't a bug, but qcom_pmic_typec_port_get_cc() and
qcom_pmic_typec_port_start() mix scoped_guard() with existing goto done
error handling.  Using explicit spin_lock_irqsave() and
spin_unlock_irqrestore() matches the rest of qcom_pmic_typec_port.c.

[ ... ]

> +static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
> +{
> +	struct pmic_typec_port *pmic_typec_port =3D tcpm->pmic_typec_port;
> +
> +	qcom_pmic_typec_port_set_wake(pmic_typec_port, false);
> +
> +	/* Non-wakeup IRQs may have been lost. Always sample both signals. */
> +	guard(spinlock_irqsave)(&pmic_typec_port->lock);
> +	pmic_typec_port->suspended =3D false;
> +	if (pmic_typec_port->debouncing_cc)
> +		pmic_typec_port->cc_pending =3D true;
> +	else
> +		tcpm_cc_change(pmic_typec_port->tcpm_port);
> +	tcpm_vbus_change(pmic_typec_port->tcpm_port);
> +}

[Severity: Medium]
Does this else branch leave a stale cc_pending flag set across resume?

If suspend overlaps an active 2 ms debounce with cc_pending set,
qcom_pmic_typec_port_cc_debounce() can run while suspended is true, clear
debouncing_cc, and leave cc_pending true.  On resume, this else branch calls
tcpm_cc_change() without clearing cc_pending.

The stale flag persists until the next set_cc() or start_toggling() finishes
its debounce and emits a spurious tcpm_cc_change(), which in states like
SRC_TRY_DEBOUNCE resets the port to SRC_TRY_WAIT.  Clearing cc_pending in
the else branch avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797346316.gi=
t.vladislav.poplavskiy2004@gmail.com?part=3D4
