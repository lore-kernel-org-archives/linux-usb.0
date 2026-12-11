Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007367;
	b=ZvHGQAgBCWMFfzFRXbTATRbhpMuufAQPdGdtSbmz2avt9aCOd+LxUe6i7RLM6ER8ilH6
	 h8LdcAGjlfyU+dM63LOkMx91BMykBchsBh5LLxMczubdln6G/HKVCcBGK2rMlRiAGYMRZ
	 RHylb6Pnb8W3ITl8J5JZPcVtaxcpBZnm3cB65BzhDNGjycBSTWMcooP53iPSg0475eA0w
	 hzhlNjXsz8z1h9pd1563daWPKqOdM6cPzuuMN+LUSOTVJaJs/EtiMBwqBlwvDtpGiLviQ
	 YSjTfgJPCrmt58Adsf6Fu112aSf3r/sv9Mn8cZ167E8VbfVPeDqmmixmg+EjkVnB3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jCdCy1akOtlpg7ctQ/zTgsrMS2CMlhfULLiCe1V0Au0=;
	b=n2RVygRcB//+nUSH7SWJTRwvNxK/ZHV+9L0AjTfF4QlCUqv73ml0X+0JvD/ZcpaJ4SaM
	 b9ZEyBRuYvN+ZXfjK0rX7oIlM85+wpqnDllzoiCrNzAtoHqqKcE0Qtw9s6zc8fRWCSh33
	 /L+trx3K30Hsci14LjC7PN5RDit7s6XfC/ATXmZpFwh3LkNTm7sKPS57TUy+O4axYN0tZ
	 Z9Prclo7ctRrI+v0RVZhXc7ATsG+di7miGbav7g5FUyyH8THpNTMG1K3xBpfFcf+ERSd8
	 PztH3in4KEQ13S0nOc4Jk+NWv1qZw7nq/D5U+x0PTDYAxuzOFnAIV4XbkIk/p+HjPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB85SCwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDB8606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eB85SCwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B68A1F01562;
	Fri, 11 Dec 2026 16:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007367;
	bh=jCdCy1akOtlpg7ctQ/zTgsrMS2CMlhfULLiCe1V0Au0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eB85SCwaB0O+D3awW7d4sV74FupN4d489znoYRSvUgSxxhOdjk2fTY+GGKIpMYOtK
	 zmQalU7rKaIfXo7Yh+OhSWyKjSUYvb7FP1LPz7NlWQXpdOBa0qxaQkL+WN8/w2osvX
	 wibBxiUK8wlxx7jfWNnnCIyFSb6waRA9PP05e5+Wr8zjAeCoXgYoWpcpPjrUL5s95i
	 A/r9/kZ925O1HtWw9gllEIhHswOxOlPJpy3ledtFDzhTPollztSks81heMDMTG14cj
	 E6HVOvTkdAZoq7d6yhQNeckcOidWHQhcocrXlfUiEE6DlHrTiSAdp7Gsffzo11tw3I
	 M42i18Wa6Pc/Q==
Message-ID: <sashiko-outbox-263996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] soc: qcom: pmic_glink: Deliver notifications
 from a freezable workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-5-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-5-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:42:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] pmic_glink: deferring notifications stalls UCSI command
  completions
- [Medium] pmic_glink: non-freezable client work still runs during
  device suspend
- [Medium] pmic_glink: pmic_glink_update_state() drops state changes on
  OOM
- [Medium] soc: qcom: pmic_glink: hdr->type filter may queue battmgr
  enable ack
- [Low] pmic_glink: pmic_glink_add_notification() evicts event before
  allocation
--

commit 46638c45b79b16a74497a6daa14d96fd4189192b
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue

This commit queues non-response PMIC GLINK notifications and service state
changes onto a list and dispatches them from a work item on
system_freezable_wq, while continuing to dispatch PMIC_GLINK_REQ_RESP
messages immediately.

> diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
> index 0e354fcd87c9f..805c4ee85bbaf 100644
> --- a/drivers/soc/qcom/pmic_glink.c
> +++ b/drivers/soc/qcom/pmic_glink.c

[ ... ]

> +static void pmic_glink_add_notification(struct pmic_glink *pg, const voi=
d *data, size_t len)
> +{

[ ... ]

> +	if (pg->num_notifications =3D=3D PMIC_GLINK_MAX_NOTIFICATIONS) {
> +		list_for_each_entry(event, &pg->events, node) {
> +			if (event->len)
> +				break;
> +		}
> +		list_del(&event->node);
> +		kfree(event);
> +		pg->num_notifications--;
> +		pg->num_dropped++;
> +	}
> +
> +	event =3D kmalloc_flex(*event, data, len, GFP_ATOMIC);
> +	if (!event) {
> +		pg->num_dropped++;
> +		return;
> +	}

[Severity: Low]
Should kmalloc_flex() happen before evicting the oldest queued event?  If
the queue is at PMIC_GLINK_MAX_NOTIFICATIONS and the GFP_ATOMIC allocation
fails, this drops both the evicted notification and the incoming one instead
of keeping the existing 64 entries.

[ ... ]

>  static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *d=
ata,
>  				     int len, void *priv, u32 addr)
>  {

[ ... ]

> +	/* The sender of a request is waiting for the response */
> +	if (le32_to_cpu(hdr->type) =3D=3D PMIC_GLINK_REQ_RESP) {
> +		pmic_glink_dispatch(pg, data, len);
> +		return 0;
>  	}
> -	spin_unlock_irqrestore(&pg->client_lock, flags);
> +
> +	guard(spinlock_irqsave)(&pg->event_lock);
> +
> +	pmic_glink_add_notification(pg, data, len);
> +	queue_work(system_freezable_wq, &pg->deliver_work);

[Severity: High]
Can deferring PMIC_GLINK_NOTIFY messages to system_freezable_wq stall UCSI
command completions during suspend?

In ucsi_glink, ucsi_sync_control_common() sends UC_UCSI_WRITE_BUF_REQ and
then waits up to 10 seconds on ucsi->complete.  That completion is only
signaled by ucsi_notify_common(), which is triggered when
pmic_glink_ucsi_callback() receives UC_UCSI_USBC_NOTIFY_IND, a
PMIC_GLINK_NOTIFY message.

All UCSI workers that call ucsi_sync_control_common() (ucsi->notify_work,
con->work on system_wq, and delayed partner tasks on con->wq) are
non-freezable, and pmic_glink_ucsi_driver has no suspend callback calling
ucsi_suspend():

suspend                      kworker (system_wq / con->wq)
freeze_workqueues_begin()
  (freezable wq frozen)
                             ucsi_sync_control_common()
                               ucsi->ops->async_control(...)
                               wait_for_completion_timeout(&ucsi->complete)
<rpmsg irq>
  pmic_glink_rpmsg_callback()
    queue_work(system_freezable_wq, ...)  <-- stuck until resume
                             returns -ETIMEDOUT after 10s

When a UCSI command is in flight or starts after system_freezable_wq
freezes, the completion notification stays queued until resume, causing a
10-second -ETIMEDOUT and leaving the PPM with unacknowledged command state.

[Severity: Medium]
Does filtering only on PMIC_GLINK_REQ_RESP risk queueing the reply to
BATTMGR_REQUEST_NOTIFICATION?

Unlike other PMIC GLINK requests, qcom_battmgr_enable_worker() sends
BATTMGR_REQUEST_NOTIFICATION with hdr.type set to PMIC_GLINK_NOTIFY while
still waiting synchronously on battmgr->ack:

drivers/power/supply/qcom_battmgr.c:qcom_battmgr_enable_worker() {
	struct qcom_battmgr_enable_request req =3D {
		.hdr.owner =3D cpu_to_le32(PMIC_GLINK_OWNER_BATTMGR),
		.hdr.type =3D cpu_to_le32(PMIC_GLINK_NOTIFY),
		.hdr.opcode =3D cpu_to_le32(BATTMGR_REQUEST_NOTIFICATION),
	};
	int ret;

	ret =3D qcom_battmgr_request(battmgr, &req, sizeof(req));
}

Both qcom_battmgr_sc8280xp_callback() and qcom_battmgr_sm8350_callback()
complete battmgr->ack on opcode BATTMGR_REQUEST_NOTIFICATION without
checking hdr->type.  If firmware echoes PMIC_GLINK_NOTIFY in its reply,
pmic_glink_rpmsg_callback() queues the ack on system_freezable_wq instead
of dispatching it immediately.

If system_freezable_wq freezes right after SERVREG_SERVICE_STATE_UP
schedules qcom_battmgr_enable_worker() on non-freezable system_wq (or if
pmic_glink_add_notification() drops the entry), qcom_battmgr_request()
times out with -ETIMEDOUT, and delivering the delayed reply after resume
can spuriously complete a later qcom_battmgr_request().

[ ... ]

> -static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
> +static void pmic_glink_update_state(struct pmic_glink *pg)
>  {

[ ... ]

> +	if (new_state =3D=3D pg->service_state)
> +		return;
> +
> +	event =3D kzalloc_obj(*event);
> +	if (!event)
> +		return;
> +
> +	event->state =3D new_state;
> +	pg->service_state =3D new_state;

[Severity: Medium]
Can an allocation failure here permanently desynchronize pg->service_state
from the actual service state?

If kzalloc_obj() fails on a SERVREG_SERVICE_STATE_UP to
SERVREG_SERVICE_STATE_DOWN transition during a coprocessor restart,
pg->service_state remains SERVREG_SERVICE_STATE_UP.  When the service later
recovers, new_state =3D=3D pg->service_state causes an early return, so cli=
ents
never receive either DOWN or UP and never re-register UCSI or re-enable
altmode and battery notifications.

Similarly, if allocation fails on the initial SERVREG_SERVICE_STATE_UP
transition in pmic_glink_rpmsg_probe(), probe still returns 0 without
notifying clients.

[ ... ]

> +static void pmic_glink_deliver_work(struct work_struct *work)
> +{

[ ... ]

> +		if (event->len)
> +			pmic_glink_dispatch(pg, event->data, event->len);
> +		else
> +			pmic_glink_notify_state(pg, event->state);
> +		kfree(event);

[Severity: Medium]
Does running pmic_glink_deliver_work() on system_freezable_wq prevent
client work from running while devices are suspended?

Client callbacks such as pmic_glink_ucsi_callback() only queue work onto
non-freezable system_wq (ucsi->notify_work -> con->work) and return
immediately, and pmic_glink_ucsi_driver has no dev_pm_ops suspend callback
to flush those work items or call ucsi_suspend():

suspend                      kworker
                             pmic_glink_deliver_work()
                               pmic_glink_ucsi_callback()
                                 schedule_work(&ucsi->notify_work)
freeze_workqueues_begin()
  (deliver_work is idle)
dpm_suspend()
  dwc3_qcom_pm_suspend()
    (clocks disabled)
                             ucsi->notify_work -> con->work
                               usb_role_switch_set_role()
                                 dwc3_qcom_set_role_notifier()
                                   dwc3_qcom_vbus_override_enable()
                                     <-- QSCRATCH write with clocks off

Because dpm_prepare() holds a runtime PM reference,
pm_runtime_resume_and_get(qcom->dev) returns 0 without re-enabling clocks,
so a notification dispatched just before freeze_workqueues_begin() can
still trigger the same SM8750 register access fault and SoC reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D4
