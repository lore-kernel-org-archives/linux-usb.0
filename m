Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447644;
	b=t0tbfJIstWWTswtPNF9l/REVIL3DH61YVqOdAnxquNMPcVk/XVsNk4q7pFjXLF2yuQIC
	 7uTKbtqMnbz9+GrsWCL6EuKdXACKMySCcaYy3T/aNtoMv0LOyaJhSWfXOSofy/r0nBRyP
	 bgGdphkIYvBKvU6pN81aeJE3YIGhv2RVXzIDBgtaZ/LtTdGjToCGQz6ru4YZuGFsEh3i3
	 dNpxfdfzx0+677HK95Jiv8lInXtho7MY3Wc603BQfku8QU7bTYM11L4T2o7nKvHV04BOo
	 M7tGGZl4IfKCtRZHHQ2oasfVt/FhfZc3ceueruAaskG3tFkQ6DGX7Zoi2Vjdqd23ASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=udPzJIqLOhyll2Tkk9ffy8k2VFCp59OiVRda+zxjWtM=;
	b=fPFkcL/Oqw8ZNdvxb89m1GYiwh6iMCujl/pqcoCdSzrLmnwDvUEVgFOfqnhxTnmFOx8a
	 Baf421JamUsgqvdnPkOKGst2rHr4jDTjCiKM/bH8TCkNXJe7/M+FhtpTRCBa0BUlfIXXf
	 3KJXubk9XsMh8YMcYBqiBq7pIiBZA/NOVssaKtDUz1oqSbQDV6SQ/7dv2sjm/cAC1RT+7
	 0G9n0caubS8lHdPhTvexRViX7yXknHqVfH340XuDIxvdy49GOcqJo+Af1M/KtV7mCkWv/
	 7BwNDuUUR6ACaojWe5CRvb5f2WoifSuy3LOkZpWBcPtTJNEsWBneJ+G75DTd5HtqGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvNKMeZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED49606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 19:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvNKMeZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869231F00936;
	Wed, 16 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447643;
	bh=udPzJIqLOhyll2Tkk9ffy8k2VFCp59OiVRda+zxjWtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvNKMeZ6Vxo1GvmTJxSCR6JOSN47vMRQdhlZw3nAPYzVDLdyJKwz/aZV0zfdHdhdW
	 mW2RpfvLZOAoJo8r5+fh7l3XydHR8KsiSOa57+hQp9dc5t/5TXWGyNfiT6csdgwmgQ
	 4TgvIU13qL71xHlv6g0tiMcu1+HDqc9KZ9CpBhl+QTjW29CvHXFnuzJL3W7J5XCS1l
	 JgxoHIWLTDU7BywowMHU3fpH17ljD/5AIFzApzsqY+2jdZKZryxLIhMM9wzey3zhkr
	 3lwJL7m04Eq3OphPLvbVqBA4ozLnaMMF2qFUIkGcQQV50wobj3IPFhTOXrcKW584Jj
	 VaCZ5uQNQH5UQ==
Message-ID: <sashiko-outbox-273680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Handle connector changes on
 unreported connectors
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Melikidze" <mezigore@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216184651.81383-1-mezigore@gmail.com>
References: <aw2Jjyn-nzNRAlaD@black.igk.intel.com>
 <20261216184651.81383-1-mezigore@gmail.com>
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
Date: Wed, 16 Dec 2026 19:00:43 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] usb: typec: ucsi: NULL deref in ucsi_gram_sync_control() on
  bogus status read
- [High] usb: typec: ucsi: cancelling bogus_work leaks EVENT_PENDING
  flag
- [High] usb: typec: ucsi: use-after-free of ucsi via re-queued
  bogus_work on remove
- [Medium] usb: typec: ucsi: unbounded bogus GET_CONNECTOR_STATUS
  retries and error spam
- [Medium] usb: typec: ucsi: ucsi_init() bypasses bogus connector change
  handling
- [Medium] usb: typec: ucsi: bogus status handler drops events and omits
  connector ACK
- [Medium] usb: typec: ucsi: ucsi_suspend() cancels bogus_work before
  resume_work
- [Low] usb: typec: ucsi: data race on bogus_connector after clearing
  EVENT_PENDING
--

commit d04754a6dbb0e78ff6dd2c9693d2ab3726039283
Author: David Melikidze <mezigore@gmail.com>

usb: typec: ucsi: Handle connector changes on unreported connectors

When firmware raises a Connector Change notification for a connector
beyond cap.num_connectors, this patch schedules a work item to issue
GET_CONNECTOR_STATUS without registering the connector, and warns once
instead of logging an error on every event.

Link: https://lore.kernel.org/linux-usb/18c22d05-af53-4d94-b6ff-91441adc65c=
2@gmail.com/

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..449a03f724148 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -37,6 +37,28 @@
>   */
>  #define UCSI_SWAP_TIMEOUT_MS	5000
> =20
> +/*
> + * Some firmware reports fewer connectors in GET_CAPABILITY than it rais=
es
> + * Connector Change events for, and repeats such an event until the stat=
us of
> + * that connector has been read. Read it without registering the connect=
or,
> + * acknowledging only the command completion.
> + */
> +static void ucsi_bogus_connector_change(struct ucsi *ucsi, u8 num)
> +{
> +	dev_warn_once(ucsi->dev,
> +		      FW_BUG "connector change on connector %u, but only %u reported\n=
",
> +		      num, ucsi->cap.num_connectors);
> +
> +	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE))
> +		return;
> +
> +	if (test_and_set_bit(EVENT_PENDING, &ucsi->flags))
> +		return;
> +
> +	ucsi->bogus_connector =3D num;
> +	schedule_work(&ucsi->bogus_work);
> +}

[Severity: Medium]
Can a PPM that rejects or stalls on an out-of-range connector number cause
unbounded retries and error spam here?

ucsi_handle_bogus_connector_change() clears EVENT_PENDING even after
permanent errors such as -EINVAL or -ETIMEDOUT, with no retry limit or
backoff.  When a spec-compliant PPM replies with UCSI_CCI_ERROR and
UCSI_ERROR_INVALID_CON_NUM, ucsi_send_command_common() calls
ucsi_read_error(), which issues extra synchronous commands under ppm_lock
and logs an unratelimited dev_err() on every retry.  Each retry can hold
ppm_lock and EVENT_PENDING for up to UCSI_TIMEOUT_MS on system_percpu_wq,
starving real connector events and stalling ucsi_suspend().

Stopping retries after a permanent error (or limiting this workaround to
affected platforms) would avoid that loop.

>  void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
>  {
>  	/* Ignore bogus data in CCI if busy indicator is set. */
> @@ -48,8 +70,7 @@ void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
>  		    UCSI_CCI_CONNECTOR(cci) <=3D ucsi->cap.num_connectors)
>  			ucsi_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
>  		else
> -			dev_err(ucsi->dev, "bogus connector number in CCI: %lu\n",
> -				UCSI_CCI_CONNECTOR(cci));
> +			ucsi_bogus_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
>  	}

[Severity: Medium]
Does ucsi_init() miss this handling when an unreported connector change is
already pending in CCI at boot?

At the end of ucsi_init(), ucsi->ops->read_cci() checks for a connector
change that arrived before ucsi->ntfy was set and calls
ucsi_connector_change() directly.  Because only ucsi_notify_common()
dispatches out-of-range numbers to ucsi_bogus_connector_change(),
ucsi_connector_change() rejects them with a warning instead of scheduling
bogus_work, leaving the latched CCI uncleared.

[ ... ]

> @@ -266,6 +287,21 @@ static int ucsi_send_command_common(struct ucsi *ucs=
i, u64 cmd,
>  	return ret;
>  }
> =20
> +static void ucsi_handle_bogus_connector_change(struct work_struct *work)
> +{
> +	struct ucsi *ucsi =3D container_of(work, struct ucsi, bogus_work);
> +	u64 command =3D UCSI_GET_CONNECTOR_STATUS |
> +		      UCSI_CONNECTOR_NUMBER(ucsi->bogus_connector);
> +	int ret;
> +
> +	ret =3D ucsi_send_command_common(ucsi, command, NULL, 0, NULL, 0, false=
);

[Severity: High]
Can passing NULL for the response buffer here cause a NULL pointer
dereference in ucsi_gram_sync_control()?

Every other UCSI_GET_CONNECTOR_STATUS caller passes a non-NULL buffer.
On LG Gram systems, ucsi_gram_sync_control() assumes val is valid whenever
ua->check_bogus_event was set by a prior partner source UCSI_GET_PDOS:

drivers/usb/typec/ucsi/ucsi_acpi.c:ucsi_gram_sync_control() {
    ...
	if (UCSI_COMMAND(ua->cmd) =3D=3D UCSI_GET_CONNECTOR_STATUS &&
	    ua->check_bogus_event) {
		/* Clear the bogus change */
		if (*(u16 *)val =3D=3D bogus_change)
			*(u16 *)val =3D 0;

		ua->check_bogus_event =3D false;
	}
    ...
}

When bogus_work sends UCSI_GET_CONNECTOR_STATUS with data=3DNULL and size=
=3D0,
*(u16 *)val dereferences NULL and crashes the kernel.  Passing NULL also
causes ucsi_sync_control_common() to skip ops->read_message_in(), unlike
debugfs ucsi_cmd() which provides a response buffer.

> +	clear_bit(EVENT_PENDING, &ucsi->flags);

[Severity: Medium]
Will keeping EVENT_PENDING set until ucsi_send_command_common() returns
silently drop a real connector change reported during command completion?

With conn_ack=3Dfalse, ucsi_acknowledge() neither sends
UCSI_ACK_CONNECTOR_CHANGE nor clears EVENT_PENDING before ACK_CC_CI.
In ucsi_notify_common(), UCSI_CCI_CONNECTOR(cci) is dispatched to
ucsi_connector_change() before complete(&ucsi->complete) wakes this
worker, so a queued change on a real port advertised in COMMAND_COMPLETE
or ACK_COMPLETE sees EVENT_PENDING still set and is dropped.

Omitting UCSI_ACK_CONNECTOR_CHANGE globally also leaves the Connector
Change Indicator uncleared on spec-compliant PPMs that require it.

> +	if (ret < 0)
> +		dev_err_ratelimited(ucsi->dev,
> +				    "con%u: GET_CONNECTOR_STATUS failed (%d)\n",
> +				    ucsi->bogus_connector, ret);
> +}

[Severity: Low]
Is there a data race on ucsi->bogus_connector here?  Once
clear_bit(EVENT_PENDING, &ucsi->flags) runs, a concurrent
ucsi_bogus_connector_change() can overwrite ucsi->bogus_connector while
dev_err_ratelimited() reads it; snapshotting it into a local variable
before clearing EVENT_PENDING avoids the race.

[ ... ]

> @@ -2250,6 +2286,7 @@ int ucsi_suspend(struct ucsi *ucsi)
>  	 * EC is stopped for suspend; state is re-read on resume.
>  	 */
>  	cancel_delayed_work_sync(&ucsi->work);
> +	cancel_work_sync(&ucsi->bogus_work);

[Severity: High]
Does cancelling a queued bogus_work here leak EVENT_PENDING and wedge all
connector change handling after resume?

ucsi_bogus_connector_change() sets EVENT_PENDING before scheduling
bogus_work, and only ucsi_handle_bogus_connector_change() clears it.  If
cancel_work_sync(&ucsi->bogus_work) dequeues the work before it runs,
EVENT_PENDING stays set because neither ucsi_resume() nor
ucsi_resume_work() clears it, causing ucsi_connector_change() to drop all
subsequent events on every port.

The same leak happens in ucsi_unregister() for backends such as ucsi_glink
and ucsi_ccg that re-register the same struct ucsi instance.  Clearing
EVENT_PENDING when cancel_work_sync() returns true would prevent it.

>  	cancel_delayed_work_sync(&ucsi->resume_work);

[Severity: Medium]
Should cancel_work_sync(&ucsi->bogus_work) come after
cancel_delayed_work_sync(&ucsi->resume_work), as in ucsi_unregister()?

If ucsi_resume_work() is still running or retrying when ucsi_suspend()
cancels bogus_work, it can re-enable PPM notifications and allow a bogus
notification to re-queue bogus_work, letting it access firmware after the
EC is stopped for suspend.

[ ... ]

> @@ -2469,6 +2507,8 @@ void ucsi_unregister(struct ucsi *ucsi)
>  	/* Disable notifications */
>  	ucsi->ops->async_control(ucsi, cmd);
> =20
> +	cancel_work_sync(&ucsi->bogus_work);

[Severity: High]
Can a late notification re-queue bogus_work after ucsi_unregister() and
cause a use-after-free in ucsi_destroy()?

ucsi_unregister() leaves ucsi->ntfy set and uses cancel_work_sync() rather
than disable_work_sync(), while backends such as ucsi_acpi_remove() and
ucsi_ccg_remove() keep their notifier or IRQ active until after
ucsi_unregister() returns:

CPU0                              CPU1
ucsi_acpi_remove()
  ucsi_unregister()
    cancel_work_sync(&ucsi->bogus_work)
                                  ucsi_acpi_notify()
                                    ucsi_bogus_connector_change()
                                      schedule_work(&ucsi->bogus_work)
  ucsi_destroy()
    kfree(ucsi)
  acpi_remove_notify_handler()
                                  ucsi_handle_bogus_connector_change()
                                    ucsi->bogus_connector  <-- use-after-fr=
ee

Because ucsi_destroy() frees struct ucsi without stopping bogus_work, the
re-queued work item dereferences freed memory.  Clearing ucsi->ntfy or
using disable_work_sync() in ucsi_unregister() would prevent re-queueing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184651.8138=
3-1-mezigore@gmail.com?part=3D1
