Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296882;
	b=EtnbOYcwqHT+oEh2mYHur5px8uWKK0IrWmkpy0y6DvbR+moUq6iBCRCay8KoD8HzD55g
	 DHY+fxdEzkpTvv7EbBfeMHCNn/QQgVl5jC6Ybz3FbSTHtV/Bsp4I94P6OViB+jnYs9PiG
	 n95RWPr8TUVwjv3EVFbE2z3pPtlab84fuArXWjxn7Akts1FiwPjv/NHyqkui+7G653rEN
	 wk2gYjIaIdek+rnXnwbYLqY0JFUuuNJ49rm7R5ZHCH4iqzaZp7ghHsL1RRxV2fxNJCscf
	 hl93UEUbrD6W2j8qkeXcC6yZhzfm/cPEzV/oNFCBYp6OwiJZjod7/ZAbyYp2WH3F5lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pcf73PUI+RL/Rih0J7kJ6dEHC6KxnhMY9hmKGtTjUMg=;
	b=dBRjtVgGph2FwDHIZ8r8bGEWoBdkYpV7aV7E8zVFRQdzXxUNefb1lN10t4Cnib+y/e2S
	 L8HFZ2dA4S02h1lB1Ch7age0UyJHVkrsbkSeOf3zTCMgQi11yRdiPOghj4dAsC2rsV7ZM
	 b4K2XQ7Kap0oxOkA28wM/uDpXKK83ZCBzUYXU2evidFpy+Wqha3AC4YpRiPIIW6fcRSCj
	 zlFHYRNBiIaTN3zUkmfd4VHEcpbuEjrSMqta+9ddQxmyWAxDAtvyJRD7P93sBjVEnDoa1
	 Ltcz/eF00jytTfRW/WcvOYxOTj8k24jKCefp0ECRtLHmFUrDiXUtPGSDRLQXoyN2Vzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBcpDVcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72C2606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBcpDVcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5301F00936;
	Tue, 15 Dec 2026 01:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797296881;
	bh=Pcf73PUI+RL/Rih0J7kJ6dEHC6KxnhMY9hmKGtTjUMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eBcpDVcLhW0DPNImNjoW6jYL7j+p5XeqLZK+9N8as+h62EEqGLPesO+QQ8kYhI83c
	 fRNoqTK9DcHrVK9e+wULBrAII8TbHY9zeiwVGeOrGZchdqXnWbF1eGvoAjWMHjtp3L
	 P0lzR6IC+LHWl6rMbqRALwScJKm+qnv1NxH2EM50nxRnlsJ18ERcqqjrWo9fwAP5eD
	 /vKo200oI1/rGhtE9MchjEb1j5hTT+PJyJOQNLeE5gvcdrr4yuzj2m1Lu4IhnenfRF
	 x68g1BBGEWM4ebL98lDmpEKs41kk0qJQzsb5tnMmKjBine2b3bqOevjqS4hdDDM7U8
	 zlqLfRxC8lwKQ==
Message-ID: <sashiko-outbox-269739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215005115.1796127-1-acelan@gmail.com>
References: <20261215005115.1796127-1-acelan@gmail.com>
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
Date: Tue, 15 Dec 2026 01:08:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: typec: ucsi: timeout poll_cci() accepts stale
  COMMAND_COMPLETE
- [High] usb: typec: ucsi: timeout poll_cci() re-queues work in
  ucsi_unregister()
- [Medium] usb: typec: ucsi: timeout poll_cci() loops on un-ACKed
  connector change
- [Medium] usb: typec: ucsi: set_bit() before reinit_completion() races
  with notify
- [Medium] usb: typec: ucsi: poll_cci() on timeout races with late
  ucsi_acpi_notify()
- [Low] usb: typec: ucsi: unordered test_bit() lacks acquire before
  read_cci()
--

commit e100edf9e3aeb957a7d882b5498694d1cf780927
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: recover from silent PPM completion in sync_control

This commit polls CCI with ->poll_cci() when wait_for_completion_timeout()
times out in ucsi_sync_control_common() and feeds the result to
ucsi_notify_common(), returning -ETIMEDOUT only if the pending flag is
still set.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..e117bd7a1e619 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -92,8 +92,15 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 co=
mmand, u32 *cci,
>  		goto out_clear_bit;
> =20
>  	if (!wait_for_completion_timeout(&ucsi->complete,
> -					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
> -		ret =3D -ETIMEDOUT;
> +					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
> +		u32 polled_cci;
> +
> +		if (!ucsi->ops->poll_cci(ucsi, &polled_cci))
> +			ucsi_notify_common(ucsi, polled_cci);

[Severity: High]
Can poll_cci() accept a stale UCSI_CCI_COMMAND_COMPLETE from a previous
command and copy its MESSAGE_IN payload into the new command's buffer?

Most backends do not clear CCI when submitting a normal command.  If a
command completes but its ucsi_acknowledge() in ucsi_run_command() fails
or times out, UCSI_CCI_COMMAND_COMPLETE and MESSAGE_IN stay latched in the
PPM.  When the next command (for example ucsi_read_error() in
ucsi_send_command_common()) times out, poll_cci() reads that old
completion, clears COMMAND_PENDING, and returns 0 with the previous
command's CCI and MESSAGE_IN data, corrupting Type-C state and suppressing
timeout recovery such as write_tmo in cros_ucsi_sync_control().

On ucsi_itepd, ucsi_itepd_async_control() also leaves cached itepd->cci
intact across normal commands, and ucsi_itepd_poll_cci() returns 0 even
when itepd_process_event() sees no hardware event and hands back stale
itepd->cci.

[Severity: High]
Can calling ucsi_notify_common() on timeout re-queue connector work during
ucsi_unregister() and cause a use-after-free on ucsi->connector?

ucsi_unregister() disables PPM notifications with async_control() without
clearing UCSI_ENABLE_NTFY_CONNECTOR_CHANGE in ucsi->ntfy, then cancels
each connector's work before draining con->wq and unregistering the port:

CPU0                            CPU1
ucsi_unregister()
  async_control(ucsi, cmd)
  cancel_work_sync(&con->work)
  ucsi_unregister_port(con)
    mutex_lock(&con->lock)      ucsi_poll_worker()
                                  ucsi_sync_control_common()
                                    wait_for_completion_timeout() =3D=3D 0
                                    poll_cci()
                                    ucsi_notify_common()
                                      schedule_work(&con->work)
                                  mutex_unlock(&con->lock)
    destroy_workqueue(con->wq)
  kfree(ucsi->connector)
                                ucsi_handle_connector_change()
                                  mutex_lock(&con->lock) <-- use-after-free

The same re-scheduling happens in ucsi_suspend() when an in-flight command
times out after cancel_work_sync() has already run for that connector.

[Severity: Medium]
When UCSI_ACK_CC_CI times out, does passing polled_cci to
ucsi_notify_common() break EVENT_PENDING tracking and start an endless
retry loop?

ucsi_handle_connector_change() calls ucsi_get_connector_status(con, true),
which reaches ucsi_acknowledge(ucsi, true).  ucsi_acknowledge() clears
EVENT_PENDING before sending UCSI_ACK_CC_CI.  If that ACK times out on a
wedged PPM, poll_cci() reads the unacknowledged CCI with UCSI_CCI_CONNECTOR
still set, so ucsi_notify_common() sets EVENT_PENDING and re-schedules
con->work before ucsi_sync_control_common() returns -ETIMEDOUT.

ucsi_handle_connector_change() then clears EVENT_PENDING on its error path
even though con->work is already queued.  When con->work runs, it triggers
the dev_err_once() warning for entering without EVENT_PENDING and repeats
the timeout cycle indefinitely.

[Severity: Medium]
Can poll_cci() race with a late ucsi_acpi_notify() and overwrite ua->base
with garbage on ACPI firmware that clears ERAM on notification?

As described in 326e1c208f3f ("usb: typec: ucsi: acpi: add quirk for ASUS
Zenbook UM325"), some ACPI platforms destroy ERAM after copying CCI and
MESSAGE_IN to system memory on a notification, so a subsequent
_DSM(UCSI_DSM_FUNC_READ) from ucsi_acpi_poll_cci() fills ua->base with
garbage.  Because ucsi_acpi_poll_cci() is not serialized against
ucsi_acpi_notify() and runs unconditionally after timeout:

CPU0                             CPU1 (kacpi_notify_wq)
wait_for_completion_timeout()=3D=3D0
                                 ucsi_acpi_notify()
                                   read_cci()
                                   ucsi_notify_common()
                                     clear COMMAND_PENDING
poll_cci() -> _DSM(READ)  <-- overwrites ua->base with garbage
ucsi_notify_common(polled_cci)
test_bit(COMMAND_PENDING) =3D=3D 0
read_cci() / read_message_in()  <-- returns garbage with ret =3D=3D 0

Because COMMAND_PENDING was already cleared by the real notification,
ucsi_sync_control_common() returns 0 with corrupted CCI and MESSAGE_IN
data.

> +
> +		if (test_bit(ack ? ACK_PENDING : COMMAND_PENDING, &ucsi->flags))
> +			ret =3D -ETIMEDOUT;
> +	}

[Severity: Medium]
Can a late ucsi_notify_common() race with set_bit() before
reinit_completion() and cause a timed-out command to return 0?

ucsi_sync_control_common() sets ACK_PENDING or COMMAND_PENDING before
calling reinit_completion(&ucsi->complete), and backend notification
handlers call ucsi_notify_common() without ucsi->ppm_lock (for example,
ccg_irq_handler() updates op_data.cci before a sleeping I2C write and only
then calls ucsi_notify_common()):

CPU0                            CPU1
ucsi_sync_control_common()
  set_bit(COMMAND_PENDING)
                                ucsi_notify_common(old_cci)
                                  test_and_clear_bit(COMMAND_PENDING)
                                  complete(&ucsi->complete)
  reinit_completion(&ucsi->complete)
  async_control(ucsi, command)
  wait_for_completion_timeout() =3D=3D 0
  poll_cci() -> fails or BUSY
  test_bit(COMMAND_PENDING) =3D=3D 0  <-- returns 0 instead of -ETIMEDOUT

Even if reinit_completion() is moved before set_bit(), a late notification
from a poll_cci()-recovered command can still arrive after the next
same-type command sets its pending bit and complete it prematurely.

[Severity: Low]
Should this use test_bit_acquire() to pair with test_and_clear_bit() in
ucsi_notify_common()?

If poll_cci() fails or sees UCSI_CCI_BUSY while a concurrent notification
clears COMMAND_PENDING on another CPU, neither test_bit() nor clear_bit()
provides an acquire barrier on weakly-ordered architectures before
ucsi_acpi_read_cci() and ucsi_acpi_read_message_in() read cacheable
MEMREMAP_WB memory without locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215005115.1796=
127-1-acelan@gmail.com?part=3D1
