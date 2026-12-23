Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015535;
	b=fdK31ya9WrFdxnbVP66LgL94kdPbccDlQPimXKSE1wLXWWSff7aMYmgAgfhiWqfSVMAr
	 v+ULD9g+5vb5me78qs0QJOrZIoya5aU0O0XoD/uA7Asqo4oiAD3obg44q5zOz4lIQ4TpQ
	 mXKaezEwl1k2wwMBLtVcOLMUybXWfkWiKKRZFYIg2ZSfvnlpe1EIXKufFATXmT6rdCnic
	 RQ1lSwanVG97wpdRr3bXBqI3GkK+mbZSMUsceyYxZPUixUlH6Hk9djDS2ziGRmP6tFLcQ
	 snuKpUaH9u6eFkloM2dTK8paFvqnku7oGyMAjks7HOQhyywxBnSA+ptJTIBnCkgVqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GV71LJognWd5iKgrHrddtZ6xczLOo4m8OE68Dm5NfV4=;
	b=ydH0JMGNFdZgC/n//NvKjHXbDf09U1M2OP7DBwRpT8WZHWRzeD7xx7rnnCfKTkqQPpIj
	 eQnzYn4KRWRdBsau/B8+7j0YrRgGJJAl4D2kEf2V0v81lFb2zsxkagXS129KKqZxlqafR
	 XDXX9TfpVcwffAphD0kx6+1I0pkcyb1wLoAKQEOMkP/zfpzR53bn8uvPQvXc8vvpyW3V8
	 5ZPElox2LLYvWwGJi8Nfv35rJJM9ZsOOv0B5H7xzme30jC9goO2c2X3duM53qD3bUXauq
	 c2CVfCGfyvMXhIYSRmyJynhpLH6AUEe1zur4xg6zNc036PUJ3DEHWXS/L1+W7SviT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T74nDCz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F6E606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T74nDCz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898D51F000D9;
	Wed, 23 Dec 2026 08:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015534;
	bh=GV71LJognWd5iKgrHrddtZ6xczLOo4m8OE68Dm5NfV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T74nDCz0wuNpZ3AOOVA4rIgeAuKqAuqxnhilqf40WpOHoJG4zbUQbMdRhLe84Rqa9
	 edMmrjA+MvaTaeMWPvipeNx/jAWuowE2WK5i/QsCDuPqtJE9hoLr9ysmQU7seA2Fvc
	 FvFynj+I7SiAB09LcdSWv3XMM0S4Kx0Q/fSnsKmeqixiOVMHAg6wHOTEEjPWvD35wO
	 Tw1ngdpJzqHIOI9AcNq9NZ/iRaa0xjyujn5rUr001TX+ZqcVgx01SLGeBZ/J+2lTGJ
	 FWr4eYVyD9QCFTNfuNXeeof5rxcQ+eHe+9blwAg4l18yCtZxp6O0D3TxipbkwCfSP+
	 +/sz5DScOP5BA==
Message-ID: <sashiko-outbox-285826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Recover lost answers on ASUS
 ExpertBook B3405CCA
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QXJkYSBHw7bDp21lbg==?= <kaisergcmn@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223082907.29813-1-kaisergcmn@gmail.com>
References: <20261223082907.29813-1-kaisergcmn@gmail.com>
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
Date: Wed, 23 Dec 2026 08:45:34 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ucsi_acpi: ucsi_expertbook_sync_control() re-queues work on
  unload/suspend
- [High] ucsi_acpi: broken eb->changes clearing and sticky change bits
  on ExpertBook
- [Medium] ucsi_acpi: polled connector change lost in
  ucsi_expertbook_send()
- [Medium] ucsi_acpi: swallowed _DSM error causes retries in
  ucsi_expertbook_send()
- [Medium] ucsi_acpi: unlocked CCI read races FIFO order in
  ucsi_expertbook_notify()
- [Medium] usb: typec: ucsi: unbounded wait and 60s stalls in
  ucsi_expertbook_send()
- [Low] ucsi_acpi: ignored kfifo_put() drops events in
  ucsi_expertbook_notify()
- [Low] ucsi_acpi: data race between READ_ONCE() and plain writes to
  eb->changes
- [Low] ucsi_acpi: double-read TOCTOU of MESSAGE_IN in
  ucsi_expertbook_sync_control()
--

commit 2d407269d3b0f6c6113effcba57f86deb5f8d975
Author: Arda G=C3=B6=C3=A7men <kaisergcmn@gmail.com>

usb: typec: ucsi: acpi: Recover lost answers on ASUS ExpertBook B3405CCA

This commit adds a DMI quirk and custom sync_control, poll_cci, read_cci,
and notify handlers for the ASUS ExpertBook B3405CCA to recover from UCSI
answers erased or copied early by the EC and BIOS _Q79 method.

> diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/=
ucsi_acpi.c
> index e685b65d06abd..c414276f7853c 100644
> --- a/drivers/usb/typec/ucsi/ucsi_acpi.c
> +++ b/drivers/usb/typec/ucsi/ucsi_acpi.c

[ ... ]

> @@ -249,6 +265,240 @@ static const struct ucsi_operations ucsi_dell_ops =
=3D {
>  	.async_control =3D ucsi_acpi_async_control
>  };

[ ... ]

> +static void ucsi_expertbook_add_change(struct ucsi_acpi *ua, u32 cci)
> +{
> +	u32 con =3D UCSI_CCI_CONNECTOR(cci);
> +
> +	if (!(cci & UCSI_CCI_BUSY) && con && con <=3D UCSI_EXPERTBOOK_PORTS)
> +		ua->eb.changes |=3D BIT(con);
> +}
> +
> +/* The core looks for a connector change here at the end of its init. */
> +static int ucsi_expertbook_read_cci(struct ucsi *ucsi, u32 *cci)
> +{
> +	struct ucsi_acpi *ua =3D ucsi_get_drvdata(ucsi);
> +	unsigned long changes =3D READ_ONCE(ua->eb.changes);
> +
> +	*cci =3D changes ? __ffs(changes) << 1 : 0;
> +
> +	return 0;
> +}

[Severity: Low]
Is there a data race between READ_ONCE(ua->eb.changes) here and the plain
read-modify-write updates to eb->changes in ucsi_expertbook_add_change(),
ucsi_expertbook_send(), and ucsi_expertbook_sync_control()?

ucsi_expertbook_read_cci() runs without eb->lock from ucsi_init() and
ucsi_expertbook_report_change() while another notify worker or
ucsi_expertbook_sync_control() can concurrently modify eb->changes with
unmarked |=3D or &=3D operations, which will trigger KCSAN warnings.  Readi=
ng
eb->changes under eb->lock or using WRITE_ONCE() / atomic bitops would
avoid the race.

[ ... ]

> +static void ucsi_expertbook_notify(struct ucsi_acpi *ua)
> +{
> +	struct ucsi_expertbook *eb =3D &ua->eb;
> +	u32 cci;
> +
> +	ucsi_acpi_read_cci(ua->ucsi, &cci);
> +
> +	scoped_guard(spinlock, &eb->lock) {

[Severity: Medium]
Can reading CCI before taking eb->lock inject a stale CCI into eb->events
or enqueue notifications out of order?

ACPI device notifications run on kacpi_notify_wq with no per-device
serialization, so ucsi_expertbook_notify() can be preempted between
ucsi_acpi_read_cci() and acquiring eb->lock:

CPU0                              CPU1
ucsi_expertbook_notify()
  ucsi_acpi_read_cci(&cci)
  (preempted)
                                  ucsi_expertbook_sync_control()
                                    spin_lock(&eb->lock)
                                    eb->waiting =3D true
                                    spin_unlock(&eb->lock)
                                    ucsi_acpi_async_control(cmd)
                                    wait_event_timeout(...)
  spin_lock(&eb->lock)
  kfifo_put(&eb->events, cci)     <-- stale CCI queued as cmd answer
  wake_up(&eb->wait)

Two concurrent notify workers can also enqueue COMMAND_COMPLETE ahead of
BUSY, causing ucsi_expertbook_send() to treat a valid answer as early and
stall for 3000 ms before discarding it.  Since ucsi_acpi_read_cci() only
does a 4-byte memcpy(), moving it inside the eb->lock critical section
would serialize both cases.

> +		if (eb->waiting) {
> +			kfifo_put(&eb->events, cci);
> +			wake_up(&eb->wait);
> +			return;
> +		}

[Severity: Low]
Can kfifo_put(&eb->events, cci) silently drop a notification and its
connector-change bit if the 8-entry FIFO fills up?

eb->waiting stays true across the entire ucsi_expertbook_sync_control()
call, including sleeping _DSM evaluations.  If more than 8 notifications
arrive before ucsi_expertbook_send() drains eb->events, kfifo_put() fails
and returning here loses the event without even recording its connector
change via ucsi_expertbook_add_change().

[ ... ]

> +static u32 ucsi_expertbook_send(struct ucsi_acpi *ua, u64 command, bool =
data)
> +{
> +	bool ack =3D UCSI_COMMAND(command) =3D=3D UCSI_ACK_CC_CI;
> +	u32 done =3D ack ? UCSI_CCI_ACK_COMPLETE : UCSI_CCI_COMMAND_COMPLETE;
> +	unsigned int timeout =3D UCSI_EXPERTBOOK_ANSWER_MS;
> +	struct ucsi_expertbook *eb =3D &ua->eb;
> +	bool busy =3D false;
> +	u32 early =3D 0;
> +	u32 cci;
> +
> +	while (kfifo_get(&eb->events, &cci))
> +		ucsi_expertbook_add_change(ua, cci);
> +
> +	if (ucsi_acpi_async_control(ua->ucsi, command))
> +		return 0;

[Severity: Medium]
Should ucsi_expertbook_send() propagate the error from
ucsi_acpi_async_control() instead of returning 0?

Returning 0 conflates a failed _DSM evaluation (-EIO) with a lost EC
answer.  ucsi_expertbook_sync_control() then retries up to 10 times with a
recovery ACK on each iteration (up to 20 failing _DSM calls) and returns
-ETIMEDOUT instead of -EIO, which triggers -ETIMEDOUT-specific recovery
such as a full PPM and hard connector reset in ucsi_role_cmd().

> +
> +	while (wait_event_timeout(eb->wait, kfifo_get(&eb->events, &cci),
> +				  msecs_to_jiffies(timeout))) {
> +		if (cci & UCSI_CCI_BUSY) {
> +			busy =3D true;
> +			timeout =3D UCSI_EXPERTBOOK_BUSY_MS;
> +			continue;
> +		}
> +
> +		ucsi_expertbook_add_change(ua, cci);
> +
> +		if (cci & done) {
> +			if (ack || busy ||
> +			    cci & (UCSI_CCI_ERROR | UCSI_CCI_NOT_SUPPORTED))
> +				return cci;
> +
> +			early =3D cci;
> +			if (UCSI_CCI_CONNECTOR(cci))
> +				break;
> +			timeout =3D UCSI_EXPERTBOOK_EARLY_MS;
> +		} else if (cci && cci =3D=3D (cci & GENMASK(7, 1))) {
> +			if (!early)
> +				return 0;
> +
> +			early |=3D cci;
> +			break;
> +		}
> +	}

[Severity: Medium]
Can this wait loop stall for 3 seconds on an erased answer after
UCSI_CCI_BUSY, and up to 60+ seconds (or indefinitely) across retries?

Each iteration re-arms wait_event_timeout() with the full timeout without
an overall jiffies deadline.  When UCSI_CCI_BUSY raises timeout to 3000 ms
and the following erased answer arrives with cci =3D=3D 0, it falls through
all branches and sleeps a full 3000 ms waiting for an answer that was
already lost; repeated non-terminating notifications can keep the loop
sleeping indefinitely.

In ucsi_expertbook_sync_control(), up to 10 retries with a recovery ACK
each allow up to 20 calls to ucsi_expertbook_send(), which can block for
60+ seconds while holding ucsi->ppm_lock (compared to the 10-second
UCSI_TIMEOUT_MS cap in ucsi_sync_control_common()).  Since ucsi_suspend()
and ucsi_unregister() wait synchronously on connector work, this can stall
system suspend or driver removal.

> +
> +	if (early && !data)
> +		return early;
> +
> +	/* There are no events while the notifications are off. */
> +	if (!early && !ucsi_acpi_poll_cci(ua->ucsi, &cci) &&
> +	    cci & done && !(cci & UCSI_CCI_BUSY))
> +		return cci;

[Severity: Medium]
Does returning cci directly from the ucsi_acpi_poll_cci() fallback drop
any connector change reported in that CCI?

Unlike the event-loop paths, this return skips
ucsi_expertbook_add_change(ua, cci), so eb->changes never records the
connector bit.  ucsi_expertbook_sync_control() still sets
eb->ack_change =3D UCSI_CCI_CONNECTOR(answer), causing the immediately
following ucsi_acknowledge() to send UCSI_ACK_CONNECTOR_CHANGE and clear
the change in hardware without the core ever seeing it.

[ ... ]

> +	if (answer & UCSI_CCI_COMMAND_COMPLETE && val) {
> +		size =3D min_t(size_t, UCSI_CCI_LENGTH(answer), len);
> +
> +		/* val still has the last status. It starts with the change bits. */
> +		if (UCSI_COMMAND(command) =3D=3D UCSI_GET_CONNECTOR_STATUS &&
> +		    con <=3D UCSI_EXPERTBOOK_PORTS && size > sizeof(u16) &&
> +		    !memcmp(val + sizeof(u16), msg_in + sizeof(u16),
> +			    size - sizeof(u16)))
> +			eb->changes &=3D ~BIT(con);

[Severity: High]
Does clearing eb->changes only when memcmp() matches break connector
change handling and risk a workqueue livelock?

When status genuinely changes, memcmp() is non-zero, so BIT(con) stays
set.  The next ucsi_acknowledge() clears EVENT_PENDING and
ucsi_expertbook_report_change() re-schedules the connector work; because
ucsi_acpi_read_message_in() still copies the EC's sticky change bits in
bytes 0..1, every real change runs twice.

If any byte past offset 2 varies between reads (such as UCSI 2.1 live
current/voltage telemetry) or GET_CONNECTOR_STATUS errors with length 0,
BIT(con) is never cleared.  con->work then re-queues indefinitely and
starves port 2 since ucsi_expertbook_read_cci() always picks __ffs().

Marking all ports dirty on any lost answer also combines with the sticky
change bits to sustain 1-second partner-task storms.  Assuming val holds
the prior status breaks for zeroed buffers (debugfs ucsi_cmd() and boot),
and events without a change past offset 2 (such as UCSI_CONSTAT_CAM_CHANGE
or UCSI_CONSTAT_PDOS_CHANGE) can be silently dropped.

> +
> +		ucsi_acpi_read_message_in(ucsi, val, len);
> +	}

[Severity: Low]
Can an asynchronous _Q79 update between memcmp() and
ucsi_acpi_read_message_in() cause a TOCTOU mismatch?

Because BIOS _Q79 is NotSerialized and writes ua->base + UCSI_MESSAGE_IN
without host synchronization, reading msg_in twice allows eb->changes to
be cleared based on an older snapshot while copying newer or partially
updated bytes into val.  Snapshotting MESSAGE_IN once into a local buffer
before comparing would avoid the double read.

> +
> +	scoped_guard(spinlock, &eb->lock) {
> +		while (kfifo_get(&eb->events, &event))
> +			ucsi_expertbook_add_change(ua, event);
> +		eb->waiting =3D false;
> +	}
> +
> +	ucsi_expertbook_report_change(ua);

[Severity: High]
Can calling ucsi_expertbook_report_change() here re-queue connector work
during driver unload or suspend, causing a use-after-free?

ucsi_unregister() disables hardware notifications via async_control()
without clearing UCSI_ENABLE_NTFY_CONNECTOR_CHANGE from ucsi->ntfy, then
cancels and unregisters connectors sequentially while draining con->wq.
An in-flight command from a partner task or connector[1].work sees no
notifications, sets all port bits in eb->changes, and re-schedules
connector[0].work after cancel_work_sync() has already returned:

CPU0                                  CPU1
ucsi_unregister()
  async_control(SET_NTFY_ENABLE)
  cancel_work_sync(&con[0].work)
  ucsi_unregister_port(&con[0])
    destroy_workqueue(con[0].wq)
                                      ucsi_poll_worker()
                                        ucsi_expertbook_sync_control()
                                          eb->changes |=3D GENMASK(2, 1)
                                          ucsi_expertbook_report_change()
                                            ucsi_connector_change(ucsi, 1)
                                              schedule_work(&con[0].work)
  kfree(ucsi->connector)
                                      ucsi_handle_connector_change()
                                        con->port ...  <-- use-after-free

The cover notes mention an unmerged prerequisite patch to stop connector
change dispatch on unload, but ucsi_suspend() has the same window because
it leaves ucsi->ntfy set and con->wq active while cancelling connector
work sequentially, letting work access the EC after suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223082907.2981=
3-1-kaisergcmn@gmail.com?part=3D1
