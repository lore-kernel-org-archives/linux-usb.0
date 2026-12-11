Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007803;
	b=Im08KzXBmWYWer8MjbCl84chxTgWOXAePFRqbsUwCC/qFRACWPeBHORpN7vAxuH9QS57
	 6IUnRnZQNIJnCMFqmTnGPmuu1KnRrfSPN+yJSnwao1IQEJM/w8/dNxJYsYmJQ8gPqGppu
	 MffjO1oFA9u4aTq15RWq4BQCKxW2eGRXaVYFUrEV3BTMk62Bt9yWMw7clbQzn910oTllm
	 r3s0V1xtk+rFAG9VdUr5t1DoRIaADa5dJeXlbyra4tm48U2IuSE4TWPcghkuiEyEwpoEy
	 /By3BTU4OpfIg/EUjdIIFyEptrZBucifCyn2FC3fYonMfj+Ct/ndo9InzJea6lj42ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yn5HgKQOOPQv+aCQdEzTfXWAzDCaIWdfMDPcBihcQJY=;
	b=P4LLPdq1YvPgLInhdnplbsp4Co8ilw8REIyvwBuuwOmd7ejcBY9q7pxJCIV3syl6dJwY
	 Y4hJ5V9/p2NdJlFyEY6bsdL9Q08qEHz9az7muHG4l1lu8jUkRsM421xK9IYhaW3HK85hy
	 krnlPPf0dUfvsvpa7Qy8CJk+1AE3q1+5RMg626VzN95pzDsu/C2JoCFiylKPfQoqFDZud
	 7WakDhpLvPr2dnC4EDKZ5eMHg6IagnE0nEf/e0IuD7+MIErdtjlK3DiY7GkiXqp5b8C2g
	 sUcgGW62nx7lKScR1fSYNamTWbcz5uTsmAmzU3+6unSGJlZWQtyU3nBmhipwN3gdn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjmVTtRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD6C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjmVTtRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EB81F01562;
	Fri, 11 Dec 2026 16:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007803;
	bh=yn5HgKQOOPQv+aCQdEzTfXWAzDCaIWdfMDPcBihcQJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjmVTtRqRR5+CEgBsh8SFVLRW3sOYBQ4Rur+ms9lW6QmUI/8iCgkXEb7R8KAIh0Vx
	 C4c/WZyK19iBzz7uIGUi6e30m+KOANTvla2vF46PZJ7TnJZrXBJPRaIDuKFb5OsS3G
	 Ik/lODLWR3pzYvm1mxpG6Fd8cYRQmqVQlI/ZT3wWrMFWHf+Lv/qdWFk1JPnqLtWaSW
	 IxIiIwHr9Xh7Ub2BVOyGQ/WAWULkxv+RtKgoLgW/qPBVgfH4QbrBdk8JXthFPgYWz7
	 I+X9mjNcA66tNPZHOL4CsWU+vuFAEi3KSzNXWs4otyt0bZGcobSKZ6RBnSX6NVc0Sq
	 Wt7n2AZpCXw/A==
Message-ID: <sashiko-outbox-264008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] usb: typec: ucsi: glink: Wake up the system on
 connector changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-7-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-7-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:50:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ucsi: glink: missing wakeup handoff in
  pmic_glink_ucsi_callback()
- [Low] usb: typec: ucsi: glink: direct include of linux/pm_wakeup.h
  violates guard
--

commit 05967d5d9e533bc34870a6c824e939f6dd35a51f
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

usb: typec: ucsi: glink: Wake up the system on connector changes

This commit enables wakeup on the pmic_glink UCSI device during probe so
that pmic_glink reports UCSI notifications as wakeup events and can bring
the system out of suspend-to-idle.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56d=
f24@oss.qualcomm.com/ [1]

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index 74b7babe5d73c..3205e5d53c107 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c
> @@ -7,6 +7,7 @@
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_wakeup.h>

[Severity: Low]
Should this include <linux/device.h> instead of <linux/pm_wakeup.h>?

include/linux/pm_wakeup.h rejects direct inclusion with #error unless
_DEVICE_H_ is already defined.  This only builds today because earlier
headers pull in <linux/device.h> transitively, so a header cleanup or
reordering would break the build.

[ ... ]

> @@ -472,6 +473,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_de=
vice *adev,
>  		ucsi->port_orientation[port] =3D desc;
>  	}
> =20
> +	/* pmic_glink reports the notifications as wakeup events */
> +	ret =3D devm_device_init_wakeup(dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does enabling wakeup here need a wakeup source handoff in
pmic_glink_ucsi_callback()?

When a UCSI notification wakes the system, pmic_glink_deliver_work() calls
pmic_glink_ucsi_callback(), which only schedules ucsi->notify_work on the
non-freezable system_wq and returns without activating a wakeup source on
ucsi->dev.

Once pmic_glink_dispatch() returns and pg->events is empty,
pmic_glink_deliver_work() calls __pm_relax(pg->ws), dropping in-progress
wakeup events to zero before pmic_glink_ucsi_notify() or con->work runs.

With CONFIG_PM_AUTOSLEEP or a userspace /sys/power/wakeup_count manager,
the system can re-enter suspend before the connector change is processed.
Because notify_work and con->work run on system_wq and the driver has no
suspend callback to drain them, re-suspend can race with role switching:

pmic_glink / suspend                kworker (system_wq)
pmic_glink_ucsi_callback()
  schedule_work(&ucsi->notify_work)
__pm_relax(pg->ws)
pm_suspend()                        pmic_glink_ucsi_notify()
  dpm_suspend_start()                 ...
    dwc3_qcom_pm_suspend()              ucsi_handle_connector_change()
      clk_bulk_disable_unprepare()        ...
                                            dwc3_qcom_set_role_notifier()
                                              <-- register access, clks off

Because dwc3-qcom stays RPM_ACTIVE across system suspend,
pm_runtime_resume_and_get() in dwc3_qcom_set_role_notifier() returns 0
without re-enabling clocks, letting dwc3_qcom_vbus_override_enable()
access QSCRATCH registers with clocks disabled.

Holding a wakeup source across the asynchronous notification handling, or
draining pending work in a PM suspend callback, would prevent premature
re-suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D6
