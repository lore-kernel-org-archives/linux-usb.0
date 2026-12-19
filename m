Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688434;
	b=tTsOgPZUt8o9JRu2SsPTp8afHa7bgI9O0yxqXQ59eECtQjichBE+SUlzviItDc4ZHYxA
	 vZ1JUb6cbTKSngYSnbMW23ve0Ta6ayyAtj79Gfy1seskhxA48/HDtm8+45pPqh9eoFXCR
	 VWe9trUyuE8fhMdnnRttOv3MTkCCnfveG9e8c26F5qWrPjuRu2pzgefsfjVXtyOy/JPy4
	 aLT6iFL4VOEYwOv+Gh5eCy7h+hNkRvz2+aCbwVxAGxFUYob9JkvGoaBknwCrPq417JT1g
	 gJVGGX8jZzIk9eVfCign+z4IywReyW83t2tjp2UgPdFYJjOVjPXUJD/yWgpqsHIGvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9o2mBIM8gjBuO3e4hdGwFdF2xtZ7VG+2GRBVZeIMk+s=;
	b=Z6Pl9y2xVvzMPIZAL4CxMYtJ7kqaLw76pYLq7BR/lt6/YT5YLT0Q8zJnglhvxZKAFlc3
	 NBQuaEixI48ZBeT1qRuPMdbq8UZcPHcWmPxqUN/ydpCdiiV3ExZG9nLJBXX822oQIi9vQ
	 kUpNLF1LVgieJ0OZ8b+kEW+lfaEudHVyarjuQB4Aa2SsABbax7S2P78hxOi8aOXz4p/D2
	 wPgfavY74baTlwIrQYFR+z0P+skaiecih2l0/1LA/YHMwPXTZjiL5hoNvYrtAtIuPCgkp
	 /vkYrsUrl1lO2pGF/E7Af1wPucFfbcboBZktB0dos8ZnMmEkBUcAoPxY0wkshFQcGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYLZFOAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C083E606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYLZFOAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812501F000DA;
	Sat, 19 Dec 2026 13:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797688434;
	bh=9o2mBIM8gjBuO3e4hdGwFdF2xtZ7VG+2GRBVZeIMk+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYLZFOAO9ueUUcLqaOSB0juvLP2HYrxHQQuQeOp7Qi0ORRwhh3HNZF5N4dBo1SYgV
	 vcyCLcUFw69GwFTYeC2BJoRsSNnFID9sJxmsLsmPZZcyHt9eayxQHRnoRvsn7Xyx4w
	 kL1kiAcwt0xBs54PIWZj/1pd8gcgw59NTQxB3RfFZZ6FpcQ9sDMk1bSfReSR1dIXpR
	 AvocKydz82jHl2pTQ909KFBAFeqC9ppciIp5B4nA1BIhVjuGCYkwrk64EKnQv972w+
	 3uj4lJ2IdPqM5YLiLyC2aIC6f36p59AAHzCCRBpAmEsxF+xHsYv1dld+S2Z4G+gThA
	 zU3Au4kaY3nmQ==
Message-ID: <sashiko-outbox-279511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: glink: stop device events from
 aborting system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Ray" <rayalexs@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <8d0905f1-da52-41af-9844-e7a704850819@gmail.com>
References: <8d0905f1-da52-41af-9844-e7a704850819@gmail.com>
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
Date: Sat, 19 Dec 2026 13:53:54 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] usb: typec: ucsi: glink: suspend tears down UCSI instead of
  ucsi_suspend()
- [High] usb: typec: ucsi: glink: dangling ucsi->connector
  UAF/double-free on resume
- [High] usb: typec: ucsi: glink: resume enables notify before UCSI
  re-registration
- [High] usb: typec: ucsi: glink: suspend silences notify_work before
  ucsi_unregister()
- [High] usb: typec: ucsi: suspend unregister leaves EVENT_PENDING and
  work_count stale
- [High] usb: typec: ucsi: suspend/resume ucsi_unregister() leaks
  usb_role_sw refcounts
- [High] usb: typec: ucsi: glink: pdr_notify() drops PDR flips and races
  ucsi_registered
- [Medium] usb: typec: ucsi: suspend/resume ucsi_register() leaks
  devm_kasprintf() memory
- [Medium] usb: typec: ucsi: glink: TOCTOU race between suspended check
  and schedule_work
- [Medium] usb: typec: ucsi: glink: failed ucsi_register() on resume has
  no retry path
- [Medium] usb: typec: ucsi: glink: open-coded dev_pm_ops omits
  hibernation callbacks
--

commit 40796b68f696132aaa0075d240122f740623b33f
Author: Alex Ray <rayalexs@gmail.com>

usb: typec: ucsi: glink: stop device events from aborting system suspend

This commit adds suspend and resume callbacks to the PMIC Glink UCSI
driver to track suspend state under state_lock, drop UCSI notifications
and defer PDR-driven registration while suspended, unregister UCSI on
suspend, and re-register it on resume.  It also checks the return value
of ucsi_register() before setting ucsi_registered.

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index 2696e0b978f66..7f9982100f34b 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c

[ ... ]

> @@ -315,14 +332,21 @@ static void pmic_glink_ucsi_register(struct work_st=
ruct *work)
>  	struct pmic_glink_ucsi *ucsi =3D container_of(work, struct pmic_glink_u=
csi, register_work);
>  	unsigned long flags;
>  	bool pd_running;
> +	int ret;
> +
> +	if (pmic_glink_ucsi_is_suspended(ucsi))
> +		return;
> =20
>  	spin_lock_irqsave(&ucsi->state_lock, flags);
>  	pd_running =3D ucsi->pd_running;
>  	spin_unlock_irqrestore(&ucsi->state_lock, flags);
> =20
>  	if (!ucsi->ucsi_registered && pd_running) {
> -		ucsi_register(ucsi->ucsi);
> -		ucsi->ucsi_registered =3D true;
> +		ret =3D ucsi_register(ucsi->ucsi);
> +		if (ret)
> +			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
> +		else
> +			ucsi->ucsi_registered =3D true;
>  	} else if (ucsi->ucsi_registered && !pd_running) {
>  		ucsi_unregister(ucsi->ucsi);
>  		ucsi->ucsi_registered =3D false;

[Severity: Medium]
What happens if ucsi_register() fails transiently on resume?

pmic_glink_send() and pmic_glink_ucsi_read() can return -ECONNRESET or
-ETIMEDOUT during resume, leaving ucsi->ucsi_registered false with no
retry.  Because pmic_glink_state_notify_clients() only notifies on state
transitions, register_work will not run again while the PD service stays
up, stranding UCSI until the next sleep cycle or aDSP restart.

Also, the commit message says ucsi_register() failures are propagated, but
pmic_glink_ucsi_register() is a void work handler that only logs and drops
the error.

> @@ -342,7 +366,8 @@ static void pmic_glink_ucsi_callback(const void *data=
, size_t len, void *priv)
>  		pmic_glink_ucsi_write_ack(ucsi, data, len);
>  		break;
>  	case UC_UCSI_USBC_NOTIFY_IND:
> -		schedule_work(&ucsi->notify_work);
> +		if (!pmic_glink_ucsi_is_suspended(ucsi))
> +			schedule_work(&ucsi->notify_work);
>  		break;
>  	}
>  }

[Severity: Medium]
Can notify_work or register_work still be queued after cancel_work_sync()
in pmic_glink_ucsi_suspend() returns?

pmic_glink_ucsi_callback() drops state_lock inside
pmic_glink_ucsi_is_suspended() before calling schedule_work(), and
pmic_glink_ucsi_pdr_notify() does the same before scheduling register_work.
Because pmic_glink_ucsi_suspend() uses cancel_work_sync() instead of
disable_work_sync(), a concurrent callback can race like this:

CPU0                              CPU1
pmic_glink_ucsi_callback()
  pmic_glink_ucsi_is_suspended()
    -> returns false
                                  pmic_glink_ucsi_suspend()
                                    ucsi->suspended =3D true
                                    cancel_work_sync(&notify_work)
                                    ucsi_unregister(ucsi->ucsi)
  schedule_work(&notify_work)     <-- queued after suspend drained

Calling schedule_work() under state_lock, or pairing disable_work_sync()
in suspend with enable_work() in resume, closes this window.  Separately,
pmic_glink_ucsi_register() acquires state_lock twice in a row to read
suspended and pd_running instead of reading both in one critical section.

> @@ -351,11 +376,16 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, =
int state)
>  {
>  	struct pmic_glink_ucsi *ucsi =3D priv;
>  	unsigned long flags;
> +	bool pd_running, registered, schedule;
> =20
>  	spin_lock_irqsave(&ucsi->state_lock, flags);
>  	ucsi->pd_running =3D (state =3D=3D SERVREG_SERVICE_STATE_UP);
> +	pd_running =3D ucsi->pd_running;
> +	registered =3D ucsi->ucsi_registered;
> +	schedule =3D !ucsi->suspended && pd_running !=3D registered;
>  	spin_unlock_irqrestore(&ucsi->state_lock, flags);
> -	schedule_work(&ucsi->register_work);
> +	if (schedule)
> +		schedule_work(&ucsi->register_work);
>  }

[Severity: High]
Can pmic_glink_ucsi_pdr_notify() drop a PDR state transition that arrives
while pmic_glink_ucsi_register() is running?

pmic_glink_ucsi_register() updates ucsi->ucsi_registered only after the
blocking ucsi_register() or ucsi_unregister() call finishes, and does not
re-check ucsi->pd_running:

CPU0                              CPU1
pmic_glink_ucsi_register()
  /* ucsi_registered =3D=3D true */
  ucsi_unregister(ucsi->ucsi)
    /* blocks on GLINK I/O */
                                  pmic_glink_ucsi_pdr_notify(STATE_UP)
                                    pd_running =3D true
                                    registered =3D ucsi->ucsi_registered
                                    /* true !=3D true -> false */
                                    /* skips schedule_work() */
  ucsi->ucsi_registered =3D false   <-- UCSI stays unregistered while PD up

The symmetric race happens if PDR goes down during ucsi_register(),
leaving UCSI registered against a dead PD service.  In addition,
ucsi->ucsi_registered is read under state_lock here and in
pmic_glink_ucsi_resume(), but read and written without state_lock in
pmic_glink_ucsi_register(), pmic_glink_ucsi_suspend(),
pmic_glink_ucsi_remove(), and pmic_glink_ucsi_read_ack(), creating a data
race.

[ ... ]

> @@ -482,6 +512,47 @@ static void pmic_glink_ucsi_remove(struct auxiliary_=
device *adev)
>  	}
>  }
> =20
> +static int pmic_glink_ucsi_suspend(struct device *dev)
> +{
> +	struct pmic_glink_ucsi *ucsi =3D dev_get_drvdata(dev);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ucsi->state_lock, flags);
> +	ucsi->suspended =3D true;
> +	spin_unlock_irqrestore(&ucsi->state_lock, flags);
> +
> +	cancel_work_sync(&ucsi->notify_work);
> +	cancel_work_sync(&ucsi->register_work);

[Severity: High]
Does silencing notify_work before ucsi_unregister() stall suspend for
UCSI_TIMEOUT_MS whenever a UCSI command is in flight?

pmic_glink_ucsi_ops.sync_control uses ucsi_sync_control_common(), which
waits up to UCSI_TIMEOUT_MS (10 seconds) on ucsi->complete.  Only
ucsi_notify_common(), called from notify_work, completes it.  Because
ucsi->suspended is set and notify_work is canceled before ucsi_unregister()
drains ucsi->work and con->work, any running command or ucsi_acknowledge()
loses its completion and times out (doubling to 20 seconds when ucsi_init()
retries UCSI_SET_NOTIFICATION_ENABLE on -ETIMEDOUT).

> +
> +	if (ucsi->ucsi_registered) {
> +		ucsi_unregister(ucsi->ucsi);
> +		ucsi->ucsi_registered =3D false;
> +	}

[Severity: High]
Should pmic_glink_ucsi_suspend() and pmic_glink_ucsi_resume() use
ucsi_suspend() and ucsi_resume() instead of ucsi_unregister() and
ucsi_register()?

Calling ucsi_unregister() on every sleep tears down all Type-C ports,
partners, altmodes, power_supply devices, and connector workqueues, and
forces typec_set_mode(con->port, TYPEC_STATE_SAFE) on active mux hardware.
It also sends an unacknowledged UCSI_SET_NOTIFICATION_ENABLE write over
GLINK inside .suspend(), and forces a full ucsi_reset_ppm() polling loop
and port re-enumeration on every resume.  Using ucsi_suspend() and
ucsi_resume(), as ucsi_acpi and cros_ec_ucsi do, avoids port teardown and
suspend-time firmware traffic while restoring notifications with retries
on resume.

[Severity: High]
Does reusing the same struct ucsi across ucsi_unregister() and
ucsi_register() leave ucsi->connector as a dangling pointer?

drivers/usb/typec/ucsi/ucsi.c:ucsi_unregister() {
	...
	if (!ucsi->connector)
		return;

	for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
		cancel_work_sync(&ucsi->connector[i].work);
		ucsi_unregister_port(&ucsi->connector[i]);
		lockdep_unregister_key(&ucsi->connector[i].lock_key);
	}

	kfree(ucsi->connector);
}

ucsi_unregister() frees ucsi->connector without clearing the pointer,
ucsi->ntfy, or ucsi->cap.num_connectors.  After resume, if a second
ucsi_unregister() runs before ucsi_init() reallocates ucsi->connector (for
example on rapid re-suspend, PDR down, or early ucsi_init() failure), it
dereferences and double-frees ucsi->connector.  The same dangling pointer
also causes a use-after-free in ucsi_connector_change() on early
notifications and in debugfs readers such as ucsi_peak_curr_show() right
after ucsi_register() recreates debugfs.

[Severity: High]
Can canceling con->work inside ucsi_unregister() permanently wedge
connector change events after resume?

ucsi_connector_change() sets EVENT_PENDING in ucsi->flags before queueing
con->work, and neither ucsi_unregister() nor ucsi_register() clears it.
If con->work is pending when pmic_glink_ucsi_suspend() calls
ucsi_unregister(), EVENT_PENDING stays set and every future
ucsi_connector_change() after resume skips scheduling con->work, dropping
all subsequent plug and unplug events.  In addition, ucsi->work_count is
never reset across registrations, so retries in ucsi_init_work() accumulate
across sleep cycles until future resumes abort PPM initialization.

[Severity: High]
Does tearing down and re-registering UCSI on every sleep cycle leak
con->usb_role_sw references?

ucsi_register_port() acquires con->usb_role_sw via
fwnode_usb_role_switch_get(), taking both a device reference and a module
reference, while ucsi_unregister_port() never calls usb_role_switch_put().
Calling ucsi_unregister() and ucsi_register() on every suspend/resume
turns this into an unbounded refcount leak per connector on every sleep
cycle.

[Severity: Medium]
Does re-registering ports on every resume also leak the devm_kasprintf()
buffer allocated in ucsi_register_port_psy()?

ucsi_register_port_psy() attaches the psy_name allocation to con->ucsi->dev
with devm_kasprintf(), and ucsi_unregister_port_psy() does not free it.
Because the auxiliary device stays bound across suspend and resume, each
sleep cycle leaks one string buffer and devres node per connector.

> +
> +	return 0;
> +}
> +
> +static int pmic_glink_ucsi_resume(struct device *dev)
> +{
> +	struct pmic_glink_ucsi *ucsi =3D dev_get_drvdata(dev);
> +	unsigned long flags;
> +	bool schedule;
> +
> +	spin_lock_irqsave(&ucsi->state_lock, flags);
> +	ucsi->suspended =3D false;
> +	schedule =3D ucsi->pd_running && !ucsi->ucsi_registered;
> +	spin_unlock_irqrestore(&ucsi->state_lock, flags);
> +	if (schedule)
> +		schedule_work(&ucsi->register_work);
> +
> +	return 0;
> +}

[Severity: High]
Can clearing ucsi->suspended before register_work runs dispatch
ucsi_notify_common() on an unregistered struct ucsi?

pmic_glink_ucsi_callback() and pmic_glink_ucsi_notify() only check
pmic_glink_ucsi_is_suspended(), not ucsi->ucsi_registered:

CPU0                              CPU1
pmic_glink_ucsi_resume()
  ucsi->suspended =3D false
  schedule_work(&register_work)
                                  pmic_glink_ucsi_callback()
                                    schedule_work(&notify_work)
                                  pmic_glink_ucsi_notify()
                                    ucsi_notify_common(ucsi->ucsi, cci)
                                      ucsi_connector_change()
                                        schedule_work(&con->work)
                                        <-- use-after-free

Because ucsi_unregister() left ucsi->connector dangling with stale
ucsi->ntfy and ucsi->cap.num_connectors, any connector change notification
arriving before ucsi_init() reallocates ucsi->connector (or while
pd_running is false) schedules work inside freed memory.

> +
> +static const struct dev_pm_ops pmic_glink_ucsi_pm_ops =3D {
> +	.suspend =3D pmic_glink_ucsi_suspend,
> +	.resume =3D pmic_glink_ucsi_resume,
> +};
> +
>  static const struct auxiliary_device_id pmic_glink_ucsi_id_table[] =3D {
>  	{ .name =3D "pmic_glink.ucsi", },
>  	{},
> @@ -492,6 +563,9 @@ static struct auxiliary_driver pmic_glink_ucsi_driver=
 =3D {
>  	.name =3D "pmic_glink_ucsi",
>  	.probe =3D pmic_glink_ucsi_probe,
>  	.remove =3D pmic_glink_ucsi_remove,
> +	.driver =3D {
> +		.pm =3D &pmic_glink_ucsi_pm_ops,
> +	},
>  	.id_table =3D pmic_glink_ucsi_id_table,
>  };

[Severity: Medium]
Should pmic_glink_ucsi_pm_ops use DEFINE_SIMPLE_DEV_PM_OPS() with
pm_sleep_ptr()?

Open-coding only .suspend and .resume leaves the hibernation callbacks
(.freeze, .thaw, .poweroff, .restore) as NULL, so hibernation bypasses
the driver's PM handling.  Referencing pmic_glink_ucsi_pm_ops without
pm_sleep_ptr() also keeps the callbacks compiled in when CONFIG_PM_SLEEP
is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8d0905f1-da52-41af-=
9844-e7a704850819@gmail.com?part=3D1
